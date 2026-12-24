// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_section_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProductMetaRequest _$UpdateProductMetaRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductMetaRequest(
  name: json['name'] as String,
  description: json['description'] as String,
  unitPrice: Decimal.fromJson(json['unitPrice'] as String),
  tagIds: (json['tagIds'] as List<dynamic>).map((e) => e as String).toList(),
  status: $enumDecode(_$ProductStatusEnumMap, json['status']),
);

Map<String, dynamic> _$UpdateProductMetaRequestToJson(
  _UpdateProductMetaRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'unitPrice': instance.unitPrice,
  'tagIds': instance.tagIds,
  'status': _$ProductStatusEnumMap[instance.status]!,
};

const _$ProductStatusEnumMap = {
  ProductStatus.ACTIVE: 'ACTIVE',
  ProductStatus.INACTIVE: 'INACTIVE',
};

_UpdateProductImagesRequest _$UpdateProductImagesRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductImagesRequest(
  uploadIds: (json['uploadIds'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(int.parse(k), e as String),
  ),
);

Map<String, dynamic> _$UpdateProductImagesRequestToJson(
  _UpdateProductImagesRequest instance,
) => <String, dynamic>{
  'uploadIds': instance.uploadIds.map((k, e) => MapEntry(k.toString(), e)),
};

_UpdateProductOptionsRequest _$UpdateProductOptionsRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductOptionsRequest(
  options: (json['options'] as List<dynamic>)
      .map((e) => ProductOptionRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UpdateProductOptionsRequestToJson(
  _UpdateProductOptionsRequest instance,
) => <String, dynamic>{'options': instance.options};

_UpdateProductSizesRequest _$UpdateProductSizesRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductSizesRequest(
  sizes: (json['sizes'] as List<dynamic>)
      .map((e) => ProductSizeRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UpdateProductSizesRequestToJson(
  _UpdateProductSizesRequest instance,
) => <String, dynamic>{'sizes': instance.sizes};
