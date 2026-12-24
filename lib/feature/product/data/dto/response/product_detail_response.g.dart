// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDetailResponse _$ProductDetailResponseFromJson(
  Map<String, dynamic> json,
) => _ProductDetailResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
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
  status: $enumDecode(_$ProductStatusEnumMap, json['status']),
);

Map<String, dynamic> _$ProductDetailResponseToJson(
  _ProductDetailResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
  'options': instance.options,
  'sizes': instance.sizes,
  'tags': instance.tags,
  'images': instance.images,
  'status': _$ProductStatusEnumMap[instance.status]!,
};

const _$ProductStatusEnumMap = {
  ProductStatus.ACTIVE: 'ACTIVE',
  ProductStatus.INACTIVE: 'INACTIVE',
};
