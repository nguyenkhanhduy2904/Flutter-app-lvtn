import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'ingredient_submit_form_state.freezed.dart';

enum IngredientSubmitStatus { idle, submitting, success, failure }

@freezed
abstract class IngredientSubmitFormState with _$IngredientSubmitFormState {
  const factory IngredientSubmitFormState({
    @Default(IngredientSubmitStatus.idle) IngredientSubmitStatus submitStatus,
    String? errorMessage,
    IngredientDto? ingredient,
  }) = _IngredientSubmitFormState;
}
