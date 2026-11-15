import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'update_ingredient_response.freezed.dart';

part 'update_ingredient_response.g.dart';

@freezed
abstract class UpdateIngredientResponse with _$UpdateIngredientResponse {
  const factory UpdateIngredientResponse({
    required IngredientDto ingredientDto,
  }) = _UpdateIngredientResponse;

  factory UpdateIngredientResponse.fromJson(Map<String, dynamic> json) =>
      _$UpdateIngredientResponseFromJson(json);
}
