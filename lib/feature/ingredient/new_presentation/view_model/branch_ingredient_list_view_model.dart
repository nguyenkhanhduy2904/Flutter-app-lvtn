import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/branch_ingredient_list_state.dart';

final branchIngredientListViewModelProvider =
    NotifierProvider<BranchIngredientListViewModel, BranchIngredientListState>(
      BranchIngredientListViewModel.new,
    );

class BranchIngredientListViewModel
    extends Notifier<BranchIngredientListState> {
  @override
  BranchIngredientListState build() {
    return BranchIngredientListState();
  }

  Future<void> getBranchIngredients({
    required String branchId,
    int page = 1,
  }) async {
    state = state.copyWith(
      status: BranchIngredientListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final response = await ref
          .read(ingredientRepositoryProvider)
          .getBranchIngredients(
            branchId,
            page - 1, // Spring pages start at 0
            state.pageSize,
          );

      final data = response.data!;

      state = state.copyWith(
        status: BranchIngredientListLoadStatus.success,
        branchIngredients: data.content, // adjust to your PageResponse fields
        page: page,
        totalPage: data.totalPages, // adjust to your PageResponse fields
      );
    } catch (e) {
      state = state.copyWith(
        status: BranchIngredientListLoadStatus.failure,
        errorMessage: e.toString(),
      );
    }
  }
}
