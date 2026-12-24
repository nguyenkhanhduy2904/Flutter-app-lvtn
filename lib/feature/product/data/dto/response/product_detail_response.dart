import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_image_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_option_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_size_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'product_detail_response.freezed.dart';
part 'product_detail_response.g.dart';

@freezed
abstract class ProductDetailResponse with _$ProductDetailResponse {
  const factory ProductDetailResponse({
    required String id,
    required String name,
    String? description,
    @DecimalConverter() required Decimal unitPrice,
    required List<ProductOptionResponse> options,
    required List<ProductSizeResponse> sizes,
    required List<TagResponse> tags,
    required List<ProductImageResponse> images,
    required ProductStatus status,
  }) = _ProductDetailResponse;

  factory ProductDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailResponseFromJson(json);
}
