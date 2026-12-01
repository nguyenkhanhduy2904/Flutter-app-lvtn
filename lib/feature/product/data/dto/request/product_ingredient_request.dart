import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_ingredient_request.freezed.dart';
part 'product_ingredient_request.g.dart';

@freezed
abstract class ProductIngredientRequest with _$ProductIngredientRequest {
  const factory ProductIngredientRequest({
    required Decimal quantity,
    required String ingredientId,
  }) = _ProductIngredientRequest;

  factory ProductIngredientRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductIngredientRequestFromJson(json);
}
