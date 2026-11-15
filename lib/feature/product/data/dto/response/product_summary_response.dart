import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'product_summary_response.freezed.dart';

part 'product_summary_response.g.dart';

@freezed
abstract class ProductSummaryResponse with _$ProductSummaryResponse {
  const factory ProductSummaryResponse({
    required String id,
    required String name,
    @DecimalConverter() required Decimal unitPrice,
    required ProductStatus status,
    required Set<String> tagIds,
    String? thumbnailImageUrl
  }) = _ProductSummaryResponse;

  factory ProductSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductSummaryResponseFromJson(json);
}
