import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';

part 'ingredient_picker_state.freezed.dart';

@freezed
abstract class IngredientPickerState with _$IngredientPickerState {
  const IngredientPickerState._();

  const factory IngredientPickerState({
    @Default(IngredientListLoadStatus.initial) IngredientListLoadStatus status,
    // separate from status, so loading more doesn't hide the current list
    @Default(IngredientListLoadStatus.initial)
    IngredientListLoadStatus loadMoreStatus,
    @Default([]) List<IngredientDto> ingredients,
    @Default(1) int page,
    @Default(1) int totalPage,
    String? searchName,
  }) = _IngredientPickerState;

  bool get hasMore => page < totalPage;
}
