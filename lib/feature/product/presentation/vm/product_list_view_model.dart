import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/product_list_state.dart';

final productListViewModelProvider =
    NotifierProvider<ProductListViewModel, ProductListState>(
      ProductListViewModel.new,
    );

class ProductListViewModel extends Notifier<ProductListState> {
  final int _requestId = 0; // ignores responses from outdated requests

  @override
  ProductListState build() {
    return const ProductListState();
  }

  Future<void> getProductList({
    String? name,
    List<String> tagIds = const [],
    bool matchAllTags = false,
    int page = 1,
    int? size,
  }) async {
    // final requestId = ++_requestId;
    final pageSize = size ?? state.pageSize;

    // old rows stay in state, so the table can keep showing them
    state = state.copyWith(
      status: ProductListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getProductList(
        (name == null || name.trim().isEmpty) ? null : name.trim(),
        tagIds.isEmpty ? null : tagIds,
        matchAllTags,
        page - 1, // Spring pages start at 0, the UI starts at 1
        pageSize,
      );

      // if (requestId != _requestId) return; // a newer request started

      final data = response.data;
      state = state.copyWith(
        status: ProductListLoadStatus.success,
        products: data?.content ?? [],
        page: page,
        pageSize: pageSize,
        totalItems: data?.totalElements ?? 0,
        searchName: name,
        searchTagIds: tagIds,
        matchAllTags: matchAllTags,
      );
    } catch (error, stackTrace) {
      // if (requestId != _requestId) return;

      state = state.copyWith(
        status: ProductListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
