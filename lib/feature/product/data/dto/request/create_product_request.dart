import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_request.freezed.dart';

part 'create_product_request.g.dart';

@freezed
abstract class CreateProductRequest with _$CreateProductRequest {
  const factory CreateProductRequest({
    required String name,
    required Decimal unitPrice,
    String? description,
    required Set<String> tagIds,
    Map<String, double>? ingredientMap,
    Map<int, String>? images,
    // required bool availableAtEveryBranch,
    // Set<String>? excludedBranchIds,
  }) = _CreateProductRequest;

  factory CreateProductRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateProductRequestFromJson(json);
}
