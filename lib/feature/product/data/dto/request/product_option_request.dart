import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_option_item_request.dart';

part 'product_option_request.freezed.dart';
part 'product_option_request.g.dart';

@freezed
abstract class ProductOptionRequest with _$ProductOptionRequest {
  const factory ProductOptionRequest({
    required String name,
    required List<ProductOptionItemRequest> optionItems,
    required bool isRequired,
  }) = _ProductOptionRequest;

  factory ProductOptionRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionRequestFromJson(json);
}
