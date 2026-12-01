// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductRequest _$CreateProductRequestFromJson(
  Map<String, dynamic> json,
) => _CreateProductRequest(
  uploadIds: (json['uploadIds'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(int.parse(k), e as String),
  ),
  name: json['name'] as String,
  desc: json['desc'] as String?,
  unitPrice: Decimal.fromJson(json['unitPrice'] as String),
  tagIds: (json['tagIds'] as List<dynamic>).map((e) => e as String).toSet(),
  options: (json['options'] as List<dynamic>)
      .map((e) => ProductOptionRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  sizes: (json['sizes'] as List<dynamic>)
      .map((e) => ProductSizeRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateProductRequestToJson(
  _CreateProductRequest instance,
) => <String, dynamic>{
  'uploadIds': instance.uploadIds.map((k, e) => MapEntry(k.toString(), e)),
  'name': instance.name,
  'desc': instance.desc,
  'unitPrice': instance.unitPrice,
  'tagIds': instance.tagIds.toList(),
  'options': instance.options,
  'sizes': instance.sizes,
};
