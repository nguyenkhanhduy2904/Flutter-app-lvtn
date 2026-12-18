import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_list_state.dart';

final tagListViewModelProvider =
    NotifierProvider<TagListViewModel, TagListState>(TagListViewModel.new);

class TagListViewModel extends Notifier<TagListState> {
  @override
  build() {
    return TagListState();
  }

  Future<void> getTagList({String? searchName, int? size, int page = 1}) async {
    int pageSize = size ?? state.pageSize;

    state = state.copyWith(
      status: TagListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTagList(searchName, page - 1, pageSize);
      state = state.copyWith(
        status: TagListLoadStatus.success,
        tags: response.data?.content ?? [],
        totalItems: response.data!.totalElements,
        page: page,
        totalPage: response.data!.totalPages,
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
