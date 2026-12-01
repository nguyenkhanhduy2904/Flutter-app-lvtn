import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';

part 'product_ingredient_response.freezed.dart';
part 'product_ingredient_response.g.dart';

@freezed
abstract class ProductIngredientResponse with _$ProductIngredientResponse {
  const factory ProductIngredientResponse({
    required String id,
    required IngredientDto ingredient,
    required double quantity,
  }) = _ProductIngredientResponse;

  factory ProductIngredientResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductIngredientResponseFromJson(json);
}
