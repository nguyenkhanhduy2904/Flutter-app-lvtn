// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductResponse _$CreateProductResponseFromJson(
  Map<String, dynamic> json,
) => _CreateProductResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  unitPrice: const DecimalConverter().fromJson(json['unitPrice'] as num),
  options: (json['options'] as List<dynamic>)
      .map((e) => ProductOptionResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  sizes: (json['sizes'] as List<dynamic>)
      .map((e) => ProductSizeResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  tags: (json['tags'] as List<dynamic>)
      .map((e) => TagResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  images: (json['images'] as List<dynamic>)
      .map((e) => ProductImageResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateProductResponseToJson(
  _CreateProductResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
  'options': instance.options,
  'sizes': instance.sizes,
  'tags': instance.tags,
  'images': instance.images,
};
