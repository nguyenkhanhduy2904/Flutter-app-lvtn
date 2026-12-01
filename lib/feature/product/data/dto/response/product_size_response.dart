import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_ingredient_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'product_size_response.freezed.dart';
part 'product_size_response.g.dart';

@freezed
abstract class ProductSizeResponse with _$ProductSizeResponse {
  const factory ProductSizeResponse({
    required String id,
    required String name,
    @DecimalConverter() required Decimal additionPrice,
    required List<ProductIngredientResponse> ingredients,
  }) = _ProductSizeResponse;

  factory ProductSizeResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductSizeResponseFromJson(json);
}
