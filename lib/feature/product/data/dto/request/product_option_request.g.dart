// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_option_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductOptionRequest _$ProductOptionRequestFromJson(
  Map<String, dynamic> json,
) => _ProductOptionRequest(
  name: json['name'] as String,
  optionItems: (json['optionItems'] as List<dynamic>)
      .map((e) => ProductOptionItemRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  isRequired: json['isRequired'] as bool,
);

Map<String, dynamic> _$ProductOptionRequestToJson(
  _ProductOptionRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'optionItems': instance.optionItems,
  'isRequired': instance.isRequired,
};
