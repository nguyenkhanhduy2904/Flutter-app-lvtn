import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_option_item_response.dart';

part 'product_option_response.freezed.dart';
part 'product_option_response.g.dart';

@freezed
abstract class ProductOptionResponse with _$ProductOptionResponse {
  const factory ProductOptionResponse({
      required  String id,
      required  String name,
      required  bool isRequired,
      required  List<ProductOptionItemResponse> items
    
  }) = _ProductOptionResponse;

  factory ProductOptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductOptionResponseFromJson(json);
}