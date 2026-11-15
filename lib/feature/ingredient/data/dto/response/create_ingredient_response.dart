import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'create_ingredient_response.freezed.dart';

part 'create_ingredient_response.g.dart';

@freezed
abstract class CreateIngredientResponse with _$CreateIngredientResponse {
  const factory CreateIngredientResponse({
    required IngredientDto ingredientDto,
  }) = _CreateIngredientResponse;

  factory CreateIngredientResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateIngredientResponseFromJson(json);
}
