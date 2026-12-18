import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_list_state.dart';

final productListViewModelProvider =
    NotifierProvider<ProductListViewModel, ProductListState>(
      ProductListViewModel.new,
    );

class ProductListViewModel extends Notifier<ProductListState> {
  @override
  ProductListState build() {
    return ProductListState();
  }

  Future<void> getProductList({
    String? searchName,
    List<String>? tagIds,
    bool matchAllTags = false,
    int? size,
    int page = 1,
  }) async {
    int pageSize = size ?? state.pageSize;

    state = state.copyWith(status: ProductListLoadStatus.loading, error: null);

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getProductList(
        searchName,
        tagIds,
        matchAllTags,
        page - 1,
        pageSize,
      );

      state = state.copyWith(
        status: ProductListLoadStatus.success,
        productList: response.data?.content ?? [],
        totalItems: response.data!.totalElements,
        page: page,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: ProductListLoadStatus.failure,
        error: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
