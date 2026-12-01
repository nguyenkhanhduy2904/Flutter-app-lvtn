// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItem _$CartItemFromJson(Map<String, dynamic> json) => _CartItem(
  productId: json['productId'] as String,
  name: json['name'] as String,
  unitPrice: json['unitPrice'] as String,
  imageUrl: json['imageUrl'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  note: json['note'] as String?,
  sizeId: json['sizeId'] as String?,
  sizeName: json['sizeName'] as String?,
  additionPrice: const DecimalConverter().fromJson(
    json['additionPrice'] as num,
  ),
  ls:
      (json['ls'] as List<dynamic>?)
          ?.map((e) => OptionChoices.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$CartItemToJson(_CartItem instance) => <String, dynamic>{
  'productId': instance.productId,
  'name': instance.name,
  'unitPrice': instance.unitPrice,
  'imageUrl': instance.imageUrl,
  'quantity': instance.quantity,
  'note': instance.note,
  'sizeId': instance.sizeId,
  'sizeName': instance.sizeName,
  'additionPrice': const DecimalConverter().toJson(instance.additionPrice),
  'ls': instance.ls.map((e) => e.toJson()).toList(),
};

_OptionChoices _$OptionChoicesFromJson(Map<String, dynamic> json) =>
    _OptionChoices(
      optionId: json['optionId'] as String,
      optionName: json['optionName'] as String,
      itemId: json['itemId'] as String,
      itemName: json['itemName'] as String,
    );

Map<String, dynamic> _$OptionChoicesToJson(_OptionChoices instance) =>
    <String, dynamic>{
      'optionId': instance.optionId,
      'optionName': instance.optionName,
      'itemId': instance.itemId,
      'itemName': instance.itemName,
    };
