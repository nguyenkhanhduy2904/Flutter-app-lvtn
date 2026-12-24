import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_list_state.dart';

// autoDispose: each screen starts with a fresh list and search. Watch it while
// the screen is open, or the state is dropped between reads.
final tagListViewModelProvider =
    NotifierProvider.autoDispose<TagListViewModel, TagListState>(
      TagListViewModel.new,
    );

class TagListViewModel extends Notifier<TagListState> {
  // bumped on every getTagList, so a late loadMoreTags response is dropped
  int _generation = 0;

  @override
  build() {
    return TagListState();
  }

  Future<void> getTagList({String? searchName, int? size, int page = 1}) async {
    int pageSize = size ?? state.pageSize;

    final generation = ++_generation;

    state = state.copyWith(
      status: TagListLoadStatus.loading,
      loadMoreStatus: TagListLoadStatus.initial,
      searchName: searchName,
      errorMessage: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(searchName, page - 1, pageSize);
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(
        status: TagListLoadStatus.success,
        tags: response.data?.content ?? [],
        totalItems: response.data!.totalElements,
        page: page,
        // kept so loadMoreTags asks for pages of the same size
        pageSize: pageSize,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(
        status: TagListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Appends the next page to the current tags, keeping the current search.
  Future<void> loadMoreTags() async {
    if (state.status != TagListLoadStatus.success || !state.hasMore) return;
    if (state.loadMoreStatus == TagListLoadStatus.loading) return;

    final generation = _generation;
    final nextPage = state.page + 1;

    state = state.copyWith(loadMoreStatus: TagListLoadStatus.loading);

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(
        state.searchName,
        nextPage - 1,
        state.pageSize,
      );
      if (!ref.mounted || generation != _generation) return;

      // a page can overlap the previous one if tags changed in between
      final knownIds = {for (final tag in state.tags) tag.id};
      state = state.copyWith(
        loadMoreStatus: TagListLoadStatus.success,
        tags: [
          ...state.tags,
          ...response.data!.content.where((tag) => !knownIds.contains(tag.id)),
        ],
        totalItems: response.data!.totalElements,
        page: nextPage,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(loadMoreStatus: TagListLoadStatus.failure);
      debugPrint('Error loading more tags: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
