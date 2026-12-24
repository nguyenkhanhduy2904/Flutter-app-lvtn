import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'import_ingredient_state.freezed.dart';
part 'import_ingredient_state.g.dart';

enum ImportIngredientSubmitStatus { idle, submitting, success, failure }

@freezed
abstract class ImportIngredientState with _$ImportIngredientState {
  const factory ImportIngredientState({
    @Default(ImportIngredientSubmitStatus.idle)
    ImportIngredientSubmitStatus importStatus,
    Object? errorMessage,
    IngredientDto? response,
  }) = _ImportIngredientState;

  factory ImportIngredientState.fromJson(Map<String, dynamic> json) =>
      _$ImportIngredientStateFromJson(json);
}
