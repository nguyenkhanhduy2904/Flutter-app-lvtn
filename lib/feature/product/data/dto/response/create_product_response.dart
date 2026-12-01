import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_image_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_option_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_size_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'create_product_response.freezed.dart';
part 'create_product_response.g.dart';

@freezed
abstract class CreateProductResponse with _$CreateProductResponse {
  const factory CreateProductResponse({
    required String id,
    required String name,
    @DecimalConverter() required Decimal unitPrice,
    required List<ProductOptionResponse> options,
    required List<ProductSizeResponse> sizes,
    required List<TagResponse> tags,
    required List<ProductImageResponse> images,
  }) = _CreateProductResponse;

  factory CreateProductResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateProductResponseFromJson(json);
}
