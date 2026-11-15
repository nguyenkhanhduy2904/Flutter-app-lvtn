import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'ingredient_state.freezed.dart';

// part 'ingredient_state.g.dart';

enum IngredientSubmitStatus { idle, submitting, success, failure }

@freezed
abstract class IngredientState with _$IngredientState {
  const factory IngredientState({
    @Default(IngredientSubmitStatus.idle) IngredientSubmitStatus status,
    String? errorMessage,
    IngredientDto? response,
  }) = _IngredientState;

  // factory IngredientState.fromJson(Map<String, dynamic> json) =>
  //     _$IngredientStateFromJson(json);
}
