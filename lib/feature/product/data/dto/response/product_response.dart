import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'product_response.freezed.dart';

part 'product_response.g.dart';

@freezed
abstract class ProductResponse with _$ProductResponse {
  const factory ProductResponse({
    required String id,
    required String name,
    @DecimalConverter() required Decimal unitPrice,
    required String description,
    required String status,
    required Set<String> tagIds,
    Map<int, String?>? images,
    required Map<String, double> ingredientMap,
  }) = _ProductResponse;

  factory ProductResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductResponseFromJson(json);
}
