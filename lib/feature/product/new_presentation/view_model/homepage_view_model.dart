import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/homepage_state.dart';

final homepageViewModelProvider =
    NotifierProvider<HomepageViewModel, HomepageState>(HomepageViewModel.new);

class HomepageViewModel extends Notifier<HomepageState> {
  static const int _pageSize = 20;

  // Bumped each time a first-page load starts. A response that finishes after
  // a newer first-page load has started belongs to an old query and is dropped.
  int _tagsGeneration = 0;
  int _productsGeneration = 0;

  // The query behind `products` / `tags`, so load-more continues the same one.
  String? _tagSearchName;
  String? _productSearchName;
  bool _matchAllTags = false;

  @override
  HomepageState build() {
    return HomepageState();
  }

  Future<void> loadPage() async {
    await Future.wait([
      // keeps the selected tag on pull-to-refresh
      getProductList(
        searchName: _productSearchName,
        tagIds: state.selectedTagIds.isEmpty ? null : state.selectedTagIds,
        matchAllTags: _matchAllTags,
      ),
      getTagList(searchName: _tagSearchName),
      getBestSellers(),
      getNewArrivals(),
    ]);
  }

  Future<void> getTagList({String? searchName, int? size, int page = 1}) async {
    // int pageSize = size ?? state.pageSize;
    int pageSize = _pageSize;

    final generation = ++_tagsGeneration;
    _tagSearchName = searchName;

    state = state.copyWith(
      tagListLoadStatus: TagListLoadStatus.loading,
      tagsLoadMoreStatus: TagListLoadStatus.initial,
      tagsError: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(searchName, page - 1, pageSize);
      if (generation != _tagsGeneration) return;

      state = state.copyWith(
        tagListLoadStatus: TagListLoadStatus.success,
        tags: _onlyActiveTags(response.data?.content ?? []),
        tagsPage: page,
        tagsTotalPages: response.data?.totalPages ?? 1,
      );
    } catch (error, stackTrace) {
      if (generation != _tagsGeneration) return;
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
    int pageSize = _pageSize;

    final generation = ++_productsGeneration;
    _productSearchName = searchName;
    _matchAllTags = matchAllTags;

    state = state.copyWith(
      productListStatus: ProductListLoadStatus.loading,
      productsLoadMoreStatus: ProductListLoadStatus.initial,
      selectedTagIds: tagIds ?? const [],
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
      if (generation != _productsGeneration) return;

      state = state.copyWith(
        productListStatus: ProductListLoadStatus.success,
        products: _onlyActiveProducts(response.data?.content ?? []),
        productsPage: page,
        productsTotalPages: response.data?.totalPages ?? 1,
        // totalItems: response.data!.totalElements,
      );
    } catch (error, stackTrace) {
      if (generation != _productsGeneration) return;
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
        bestSell: _onlyActiveProducts(response.data?.content ?? []),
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
        newArrive: _onlyActiveProducts(response.data?.content ?? []),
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

  // ───────────────────── Load more (append, not replace) ─────────────────────
  //
  // Unlike getTagList / getProductList, which replace the list with page 1,
  // these add the next page to the end of the current list, so the list grows
  // on every call. They continue the query of the last first-page load (same
  // search, same tag filter) and do nothing when there is no next page or a
  // request is already running. A failed call keeps the list and sets the
  // *LoadMoreStatus to failure; calling again retries the same page.

  Future<void> loadMoreTags() async {
    if (!state.hasMoreTags) return;
    if (state.tagsLoadMoreStatus == TagListLoadStatus.loading) return;
    if (state.tagListLoadStatus == TagListLoadStatus.loading) return;

    final generation = _tagsGeneration;
    final nextPage = state.tagsPage + 1;

    state = state.copyWith(tagsLoadMoreStatus: TagListLoadStatus.loading);

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(
        _tagSearchName,
        nextPage - 1,
        _pageSize,
      );
      // the list was reloaded meanwhile; this page belongs to the old one
      if (generation != _tagsGeneration) return;

      final data = response.data;
      state = state.copyWith(
        tagsLoadMoreStatus: TagListLoadStatus.success,
        tags: _mergeTags(state.tags, _onlyActiveTags(data?.content ?? [])),
        tagsPage: nextPage,
        // no data means no more pages, which also stops retry loops
        tagsTotalPages: data?.totalPages ?? nextPage,
      );
    } catch (error, stackTrace) {
      if (generation != _tagsGeneration) return;
      state = state.copyWith(tagsLoadMoreStatus: TagListLoadStatus.failure);
      debugPrint('Error loading more tags: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> loadMoreProducts() async {
    if (!state.hasMoreProducts) return;
    if (state.productsLoadMoreStatus == ProductListLoadStatus.loading) return;
    if (state.productListStatus == ProductListLoadStatus.loading) return;

    final generation = _productsGeneration;
    final nextPage = state.productsPage + 1;
    final tagIds = state.selectedTagIds.isEmpty ? null : state.selectedTagIds;

    state = state.copyWith(
      productsLoadMoreStatus: ProductListLoadStatus.loading,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getProductList(
        _productSearchName,
        tagIds,
        _matchAllTags,
        nextPage - 1,
        _pageSize,
      );
      // the filter changed or the list was reloaded meanwhile
      if (generation != _productsGeneration) return;

      final data = response.data;
      state = state.copyWith(
        productsLoadMoreStatus: ProductListLoadStatus.success,
        products: _mergeProducts(
          state.products,
          _onlyActiveProducts(data?.content ?? []),
        ),
        productsPage: nextPage,
        // no data means no more pages, which also stops retry loops
        productsTotalPages: data?.totalPages ?? nextPage,
      );
    } catch (error, stackTrace) {
      if (generation != _productsGeneration) return;
      state = state.copyWith(
        productsLoadMoreStatus: ProductListLoadStatus.failure,
      );
      debugPrint('Error loading more products: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  // ───────────────────────── INACTIVE items (read this) ─────────────────────────
  //
  // The customer homepage must not show INACTIVE products or tags. It is NOT
  // verified whether the backend already leaves them out of these endpoints
  // (products list, best sellers, new arrivals, tags). So they are dropped
  // here, on the client, in every list above:
  //   - If the backend already filters them, these helpers do nothing.
  //   - If it does not, a page can contain fewer than 20 visible items (even
  //     none), while `totalPages` still counts the hidden ones. The UI must
  //     not treat a short or empty page as "no more": use `hasMoreProducts` /
  //     `hasMoreTags` and keep loading.
  // The proper fix is on the backend (filter by status and count only active
  // items). Once it does, these helpers and this note can be removed.

  List<ProductSummaryResponse> _onlyActiveProducts(
    List<ProductSummaryResponse> items,
  ) => [
    for (final p in items)
      if (p.status == ProductStatus.ACTIVE) p,
  ];

  List<TagResponse> _onlyActiveTags(List<TagResponse> items) => [
    for (final t in items)
      if (t.status == TagStatus.ACTIVE) t,
  ];

  // Appends `incoming` to `current`, skipping ids already present: a page can
  // overlap the previous one when items are added or removed between requests.
  List<ProductSummaryResponse> _mergeProducts(
    List<ProductSummaryResponse> current,
    List<ProductSummaryResponse> incoming,
  ) {
    final seen = {for (final p in current) p.id};
    return [
      ...current,
      for (final p in incoming)
        if (seen.add(p.id)) p,
    ];
  }

  List<TagResponse> _mergeTags(
    List<TagResponse> current,
    List<TagResponse> incoming,
  ) {
    final seen = {for (final t in current) t.id};
    return [
      ...current,
      for (final t in incoming)
        if (seen.add(t.id)) t,
    ];
  }
}
