// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order2_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order2ItemDto _$Order2ItemDtoFromJson(Map<String, dynamic> json) =>
    _Order2ItemDto(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      subTotal: const DecimalConverter().fromJson(json['subTotal'] as num),
      discounted: const DecimalConverter().fromJson(json['discounted'] as num),
      unitPrice: const DecimalConverter().fromJson(json['unitPrice'] as num),
      productId: json['productId'] as String,
      note: json['note'] as String?,
      size: json['size'] as String,
      additionPrice: const DecimalConverter().fromJson(
        json['additionPrice'] as num,
      ),
      optionItemNames:
          (json['optionItemNames'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      thumbnailUrl: json['thumbnailUrl'] as String?,
      itemStock: json['itemStock'] == null
          ? null
          : ItemStock.fromJson(json['itemStock'] as Map<String, dynamic>),
      reviewed: json['reviewed'] as bool? ?? false,
    );

Map<String, dynamic> _$Order2ItemDtoToJson(_Order2ItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'subTotal': const DecimalConverter().toJson(instance.subTotal),
      'discounted': const DecimalConverter().toJson(instance.discounted),
      'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
      'productId': instance.productId,
      'note': instance.note,
      'size': instance.size,
      'additionPrice': const DecimalConverter().toJson(instance.additionPrice),
      'optionItemNames': instance.optionItemNames,
      'thumbnailUrl': instance.thumbnailUrl,
      'itemStock': instance.itemStock,
      'reviewed': instance.reviewed,
    };
