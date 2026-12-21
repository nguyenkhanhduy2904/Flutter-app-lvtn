import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/homepage_state.dart';

final homepageViewModelProvider =
    NotifierProvider<HomepageViewModel, HomepageState>(HomepageViewModel.new);

class HomepageViewModel extends Notifier<HomepageState> {
  @override
  HomepageState build() {
    return HomepageState();
  }

  Future<void> loadPage() async {
    await Future.wait([
      getProductList(),
      getTagList(),
      getBestSellers(),
      getNewArrivals(),
    ]);
  }

  Future<void> getTagList({String? searchName, int? size, int page = 1}) async {
    // int pageSize = size ?? state.pageSize;
    int pageSize = 20;

    state = state.copyWith(
      tagListLoadStatus: TagListLoadStatus.loading,
      tagsError: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(searchName, page - 1, pageSize);

      state = state.copyWith(
        tagListLoadStatus: TagListLoadStatus.success,
        tags: response.data?.content ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        tagListLoadStatus: TagListLoadStatus.failure,
        tagsError: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getProductList({
    String? searchName,
    List<String>? tagIds,
    bool matchAllTags = false,
    int? size,
    int page = 1,
  }) async {
    // int pageSize = size ?? state.pageSize;
    int pageSize = 20;

    state = state.copyWith(
      productListStatus: ProductListLoadStatus.loading,
      productsError: null,
    );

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
        productListStatus: ProductListLoadStatus.success,
        products: response.data?.content ?? [],
        // totalItems: response.data!.totalElements,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        productListStatus: ProductListLoadStatus.failure,
        productsError: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getBestSellers({
    int days = 30,
    int page = 1,
    int size = 10,
  }) async {
    state = state.copyWith(
      bestSellStatus: ProductListLoadStatus.loading,
      bestSellerError: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);

      final now = DateTime.now().toUtc();
      final from = now.subtract(Duration(days: days));

      final response = await repo.getBestSeller(
        from.toIso8601String(),
        now.toIso8601String(),
        page - 1,
        size,
      );

      state = state.copyWith(
        bestSellStatus: ProductListLoadStatus.success,
        bestSell: response.data?.content ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        bestSellStatus: ProductListLoadStatus.failure,
        bestSellerError: error.toString(),
      );

      debugPrint('Error loading best sellers: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getNewArrivals({
    int fromLastDays = 14,
    int page = 1,
    int size = 10,
  }) async {
    state = state.copyWith(
      newArriveStatus: ProductListLoadStatus.loading,
      newArrivalError: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);

      final response = await repo.getNewArrivals(fromLastDays, page - 1, size);

      state = state.copyWith(
        newArriveStatus: ProductListLoadStatus.success,
        newArrive: response.data?.content ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        newArriveStatus: ProductListLoadStatus.failure,
        newArrivalError: error.toString(),
      );

      debugPrint('Error loading new arrivals: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
