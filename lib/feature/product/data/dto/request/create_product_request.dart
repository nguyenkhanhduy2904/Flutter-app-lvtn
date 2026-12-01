import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_option_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_size_request.dart';

part 'create_product_request.freezed.dart';

part 'create_product_request.g.dart';

@freezed
abstract class CreateProductRequest with _$CreateProductRequest {
  const factory CreateProductRequest({
    required Map<int, String> uploadIds,
    required String name,
    String? desc,
    required Decimal unitPrice,

    required Set<String> tagIds,

    required List<ProductOptionRequest> options,

    required List<ProductSizeRequest> sizes,
  }) = _CreateProductRequest;

  factory CreateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateProductRequestFromJson(json);
}
