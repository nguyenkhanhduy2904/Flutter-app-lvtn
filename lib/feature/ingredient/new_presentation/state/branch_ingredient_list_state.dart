import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/branch_ingredient_dto.dart';

part 'branch_ingredient_list_state.freezed.dart';

enum BranchIngredientListLoadStatus { initial, loading, success, failure }

@freezed
abstract class BranchIngredientListState with _$BranchIngredientListState {
  const factory BranchIngredientListState({
    @Default(BranchIngredientListLoadStatus.initial)
    BranchIngredientListLoadStatus status,
    String? errorMessage,
    @Default([]) List<BranchIngredientDto> branchIngredients,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPage,
  }) = _BranchIngredientListState;
}
