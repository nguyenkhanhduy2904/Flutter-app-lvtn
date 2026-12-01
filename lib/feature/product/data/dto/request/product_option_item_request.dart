import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_option_item_request.freezed.dart';
part 'product_option_item_request.g.dart';

@freezed
abstract class ProductOptionItemRequest with _$ProductOptionItemRequest {
  const factory ProductOptionItemRequest({required String name}) =
      _ProductOptionItemRequest;

  factory ProductOptionItemRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionItemRequestFromJson(json);
}
