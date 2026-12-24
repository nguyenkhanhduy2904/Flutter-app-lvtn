import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_picker_state.dart';

/// Search and load more for ingredient dropdowns. Kept apart from the
/// management list, so searching here doesn't change that screen.
final ingredientPickerViewModelProvider =
    NotifierProvider.autoDispose<
      IngredientPickerViewModel,
      IngredientPickerState
    >(IngredientPickerViewModel.new);

class IngredientPickerViewModel extends Notifier<IngredientPickerState> {
  static const _pageSize = 20;

  // bumped on every getIngredients, so a late response is dropped
  int _generation = 0;

  @override
  IngredientPickerState build() => const IngredientPickerState();

  Future<void> getIngredients({String? searchName}) async {
    final generation = ++_generation;

    state = state.copyWith(
      status: IngredientListLoadStatus.loading,
      loadMoreStatus: IngredientListLoadStatus.initial,
      searchName: searchName,
    );

    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.getIngredientList(searchName, 0, _pageSize);
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(
        status: IngredientListLoadStatus.success,
        ingredients: response.data?.content ?? [],
        page: 1,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(status: IngredientListLoadStatus.failure);
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Appends the next page, keeping the current search.
  Future<void> loadMore() async {
    if (state.status != IngredientListLoadStatus.success || !state.hasMore) {
      return;
    }
    if (state.loadMoreStatus == IngredientListLoadStatus.loading) return;

    final generation = _generation;
    final nextPage = state.page + 1;

    state = state.copyWith(loadMoreStatus: IngredientListLoadStatus.loading);

    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.getIngredientList(
        state.searchName,
        nextPage - 1,
        _pageSize,
      );
      if (!ref.mounted || generation != _generation) return;

      // a page can overlap the previous one if ingredients changed in between
      final knownIds = {for (final i in state.ingredients) i.id};
      state = state.copyWith(
        loadMoreStatus: IngredientListLoadStatus.success,
        ingredients: [
          ...state.ingredients,
          ...response.data!.content.where((i) => !knownIds.contains(i.id)),
        ],
        page: nextPage,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(loadMoreStatus: IngredientListLoadStatus.failure);
      debugPrint('Error loading more ingredients: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
