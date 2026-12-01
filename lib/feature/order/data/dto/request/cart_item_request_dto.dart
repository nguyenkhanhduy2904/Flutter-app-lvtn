import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item_request_dto.freezed.dart';
part 'cart_item_request_dto.g.dart';

@freezed
abstract class CartItemRequestDto with _$CartItemRequestDto {
  const factory CartItemRequestDto({
    required String lineId, // lineId in FE so we can point what wrong
    required String productId,
    required int quantity,
    String? note,
    required String sizeId,
    required List<String?> optionItemIds,
  }) = _CartItemRequestDto;

  factory CartItemRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CartItemRequestDtoFromJson(json);
}
