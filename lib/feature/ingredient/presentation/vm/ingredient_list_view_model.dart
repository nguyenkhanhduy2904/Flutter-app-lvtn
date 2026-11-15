import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/state/ingredient_list_state.dart';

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
    String? name,
    int page = 1,
    int? size,
  }) async {
    final pageSize = size ?? state.pageSize;
    state = state.copyWith(
      status: IngredientListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.getIngredientList(name, page - 1, pageSize);

      state = state.copyWith(
        status: IngredientListLoadStatus.success,
        ingredients: response.data?.content ?? [],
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
