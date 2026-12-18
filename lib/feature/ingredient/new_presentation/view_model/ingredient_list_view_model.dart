import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';

final ingredientListViewModelProvider =
    NotifierProvider<IngredientListViewModel, IngredientListState>(
      IngredientListViewModel.new,
    );

class IngredientListViewModel extends Notifier<IngredientListState> {
  @override
  IngredientListState build() {
    return IngredientListState();
  }

  Future<void> getIngredientList({
    String? ingreName,
    int page = 1,
    int? size,
  }) async {
    int pageSize = size ?? state.pageSize;

    state = state.copyWith(
      status: IngredientListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.getIngredientList(
        ingreName,
        page - 1,
        pageSize,
      );

      state = state.copyWith(
        status: IngredientListLoadStatus.success,
        ingredients: response.data?.content ?? [],
        totalItems: response.data!.totalElements,
        page: page,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: IngredientListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
