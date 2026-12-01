import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_option_item_response.freezed.dart';
part 'product_option_item_response.g.dart';

@freezed
abstract class ProductOptionItemResponse with _$ProductOptionItemResponse {
  const factory ProductOptionItemResponse({
    required String id,
    required String name,
  }) = _ProductOptionItemResponse;

  factory ProductOptionItemResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionItemResponseFromJson(json);
}
