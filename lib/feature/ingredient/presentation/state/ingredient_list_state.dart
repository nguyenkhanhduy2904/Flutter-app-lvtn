import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'ingredient_list_state.freezed.dart';

part 'ingredient_list_state.g.dart';

enum IngredientListLoadStatus { initial, loading, success, failure }

@freezed
abstract class IngredientListState with _$IngredientListState {
  const factory IngredientListState({
    @Default(IngredientListLoadStatus.initial) IngredientListLoadStatus status,
    @Default([]) List<IngredientDto> ingredients,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalItems,
    String? searchName,
    String? errorMessage,
  }) = _IngredientListState;

  factory IngredientListState.fromJson(Map<String, dynamic> json) =>
      _$IngredientListStateFromJson(json);
}
