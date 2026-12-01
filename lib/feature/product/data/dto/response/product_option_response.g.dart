// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_option_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductOptionResponse _$ProductOptionResponseFromJson(
  Map<String, dynamic> json,
) => _ProductOptionResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  isRequired: json['isRequired'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => ProductOptionItemResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductOptionResponseToJson(
  _ProductOptionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'isRequired': instance.isRequired,
  'items': instance.items,
};
