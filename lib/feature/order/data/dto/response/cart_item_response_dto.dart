import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_error_dto.dart';

import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'cart_item_response_dto.freezed.dart';
part 'cart_item_response_dto.g.dart';

@freezed
abstract class CartItemResponseDto with _$CartItemResponseDto {
  const factory CartItemResponseDto({
    required String lineId,
    required String productId,
    String? thumbnailUrl,
    required String productName,
    required String sizeName,
    required List<String?> optionItemNames,
    required int quantity,
    String? note,
    @DecimalConverter() required Decimal unitPrice,
    @DecimalConverter() required Decimal lineTotal,
    @DecimalConverter() required Decimal reducedPrice,
    @DecimalConverter() required Decimal finalPrice,
    required bool valid,
    List<PreviewErrorDto?>? errors,
  }) = _CartItemResponseDto;

  factory CartItemResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CartItemResponseDtoFromJson(json);
}
