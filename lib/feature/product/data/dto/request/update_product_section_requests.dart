import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_option_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_size_request.dart';

part 'update_product_section_requests.freezed.dart';
part 'update_product_section_requests.g.dart';

@freezed
abstract class UpdateProductMetaRequest with _$UpdateProductMetaRequest {
  const factory UpdateProductMetaRequest({
    required String name,
    required String description,
    required Decimal unitPrice,
    required List<String> tagIds,
    required ProductStatus status,
  }) = _UpdateProductMetaRequest;

  factory UpdateProductMetaRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductMetaRequestFromJson(json);
}

@freezed
abstract class UpdateProductImagesRequest with _$UpdateProductImagesRequest {
  /// Position to either a current image id or a new upload id. Images left out
  /// are removed.
  const factory UpdateProductImagesRequest({
    required Map<int, String> uploadIds,
  }) = _UpdateProductImagesRequest;

  factory UpdateProductImagesRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductImagesRequestFromJson(json);
}

@freezed
abstract class UpdateProductOptionsRequest with _$UpdateProductOptionsRequest {
  const factory UpdateProductOptionsRequest({
    required List<ProductOptionRequest> options,
  }) = _UpdateProductOptionsRequest;

  factory UpdateProductOptionsRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductOptionsRequestFromJson(json);
}

@freezed
abstract class UpdateProductSizesRequest with _$UpdateProductSizesRequest {
  const factory UpdateProductSizesRequest({
    required List<ProductSizeRequest> sizes,
  }) = _UpdateProductSizesRequest;

  factory UpdateProductSizesRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductSizesRequestFromJson(json);
}
