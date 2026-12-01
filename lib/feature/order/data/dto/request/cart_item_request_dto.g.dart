// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItemRequestDto _$CartItemRequestDtoFromJson(Map<String, dynamic> json) =>
    _CartItemRequestDto(
      lineId: json['lineId'] as String,
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
      note: json['note'] as String?,
      sizeId: json['sizeId'] as String,
      optionItemIds: (json['optionItemIds'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
    );

Map<String, dynamic> _$CartItemRequestDtoToJson(_CartItemRequestDto instance) =>
    <String, dynamic>{
      'lineId': instance.lineId,
      'productId': instance.productId,
      'quantity': instance.quantity,
      'note': instance.note,
      'sizeId': instance.sizeId,
      'optionItemIds': instance.optionItemIds,
    };
