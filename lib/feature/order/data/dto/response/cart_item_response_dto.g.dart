// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItemResponseDto _$CartItemResponseDtoFromJson(Map<String, dynamic> json) =>
    _CartItemResponseDto(
      lineId: json['lineId'] as String,
      productId: json['productId'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      productName: json['productName'] as String,
      sizeName: json['sizeName'] as String,
      optionItemNames: (json['optionItemNames'] as List<dynamic>)
          .map((e) => e as String?)
          .toList(),
      quantity: (json['quantity'] as num).toInt(),
      note: json['note'] as String?,
      unitPrice: const DecimalConverter().fromJson(json['unitPrice'] as num),
      lineTotal: const DecimalConverter().fromJson(json['lineTotal'] as num),
      reducedPrice: const DecimalConverter().fromJson(
        json['reducedPrice'] as num,
      ),
      finalPrice: const DecimalConverter().fromJson(json['finalPrice'] as num),
      valid: json['valid'] as bool,
      errors: (json['errors'] as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : PreviewErrorDto.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$CartItemResponseDtoToJson(
  _CartItemResponseDto instance,
) => <String, dynamic>{
  'lineId': instance.lineId,
  'productId': instance.productId,
  'thumbnailUrl': instance.thumbnailUrl,
  'productName': instance.productName,
  'sizeName': instance.sizeName,
  'optionItemNames': instance.optionItemNames,
  'quantity': instance.quantity,
  'note': instance.note,
  'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
  'lineTotal': const DecimalConverter().toJson(instance.lineTotal),
  'reducedPrice': const DecimalConverter().toJson(instance.reducedPrice),
  'finalPrice': const DecimalConverter().toJson(instance.finalPrice),
  'valid': instance.valid,
  'errors': instance.errors,
};
