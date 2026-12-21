import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_search_state.dart';

class ProductSearchViewModel extends Notifier<ProductSearchState> {
  Timer? _debounce;
  int _requestId = 0;

  @override
  ProductSearchState build() {
    ref.onDispose(() => _debounce?.cancel());
    return const ProductSearchState();
  }

  void onQueryChanged(String raw) {
    final query = raw.trim();
    _debounce?.cancel();
    _requestId++; // ignore any request still in flight

    if (query.isEmpty) {
      state = const ProductSearchState();
      return;
    }

    state = state.copyWith(query: query, status: ProductSearchStatus.loading);
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(query));
  }

  Future<void> _search(String query) async {
    final id = ++_requestId;
    try {
      final response = await ref
          .read(productRepositoryProvider) // your actual provider name
          .getProductList(query, null, false, 0, 6);

      if (id != _requestId) return;

      final results = response.data?.content ?? [];

      state = state.copyWith(
        status: ProductSearchStatus.success,
        results: results,
        errorMessage: null,
      );
    } catch (e) {
      if (id != _requestId) return;
      state = state.copyWith(
        status: ProductSearchStatus.failure,
        errorMessage: e.toString(),
      );
    }
  }

  void clear() {
    _debounce?.cancel();
    _requestId++;
    state = const ProductSearchState();
  }
}

final productSearchViewModelProvider =
    NotifierProvider<ProductSearchViewModel, ProductSearchState>(
      ProductSearchViewModel.new,
    );
