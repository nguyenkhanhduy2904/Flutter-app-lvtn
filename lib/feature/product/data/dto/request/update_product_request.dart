import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';

part 'update_product_request.freezed.dart';

part 'update_product_request.g.dart';

@freezed
abstract class UpdateProductRequest with _$UpdateProductRequest {
  const factory UpdateProductRequest({
    String? name,
    Decimal? unitPrice,
    String? description,
    Set<String>? tagIds,
    Map<String, double>? ingredientMap,
    Map<int, String>? images,
    bool? availableAtEveryBranch,
    Set<String>? excludedBranchIds,
    ProductStatus? status,
  }) = _UpdateProductRequest;

  factory UpdateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateProductRequestFromJson(json);
}
