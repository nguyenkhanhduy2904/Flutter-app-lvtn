import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_image_response.freezed.dart';
part 'product_image_response.g.dart';

@freezed
abstract class ProductImageResponse with _$ProductImageResponse {
  const factory ProductImageResponse({
    required String id,
    required String imageUrl,
    required int displayOrder,
  }) = _ProductImageResponse;

  factory ProductImageResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductImageResponseFromJson(json);
}
