import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/tag_list_state.dart';

final tagListViewModelProvider =
    NotifierProvider<TagListViewModel, TagListState>(TagListViewModel.new);

class TagListViewModel extends Notifier<TagListState> {
  @override
  TagListState build() {
    return const TagListState();
  }

  Future<void> getTagList({String? name, int page = 1, int? size}) async {
    final pageSize = size ?? state.pageSize;
    state = state.copyWith(
      status: TagListLoadStatus.loading,
      errorMessage: null, // clear the old error on retry
    );

    try {
      final repo = ref.read(productRepositoryProvider);

      final response = await repo.getTagList(name, page - 1, pageSize);
      final data = response.data;

      state = state.copyWith(
        status: TagListLoadStatus.success,
        tags: data?.content ?? [],
        page: page,
        pageSize: pageSize,
        totalItems: data?.totalElements ?? 0,
        searchName: name,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: TagListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
