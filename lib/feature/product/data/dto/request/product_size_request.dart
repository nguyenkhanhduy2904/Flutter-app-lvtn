import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_ingredient_request.dart';

part 'product_size_request.freezed.dart';
part 'product_size_request.g.dart';

@freezed
abstract class ProductSizeRequest with _$ProductSizeRequest {
  const factory ProductSizeRequest({
    required String name,
    required Decimal additionalPrice,
    required List<ProductIngredientRequest> ingredients,
  }) = _ProductSizeRequest;

  factory ProductSizeRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductSizeRequestFromJson(json);
}
