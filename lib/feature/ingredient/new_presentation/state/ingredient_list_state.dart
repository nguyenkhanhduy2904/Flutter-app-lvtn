import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'ingredient_list_state.freezed.dart';

enum IngredientListLoadStatus { initial, loading, success, failure }

@freezed
abstract class IngredientListState with _$IngredientListState {
  const factory IngredientListState({
    @Default(IngredientListLoadStatus.initial) IngredientListLoadStatus status,
    String? errorMessage,
    @Default([]) List<IngredientDto> ingredients,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPage,
    @Default(0) int totalItems,
    String? searchName,
  }) = _IngredientListState;
}
