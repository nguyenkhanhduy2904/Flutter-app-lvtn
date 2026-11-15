// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProductRequest _$UpdateProductRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductRequest(
  name: json['name'] as String?,
  unitPrice: json['unitPrice'] == null
      ? null
      : Decimal.fromJson(json['unitPrice'] as String),
  description: json['description'] as String?,
  tagIds: (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toSet(),
  ingredientMap: (json['ingredientMap'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  images: (json['images'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(int.parse(k), e as String),
  ),
  availableAtEveryBranch: json['availableAtEveryBranch'] as bool?,
  excludedBranchIds: (json['excludedBranchIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toSet(),
  status: $enumDecodeNullable(_$ProductStatusEnumMap, json['status']),
);

Map<String, dynamic> _$UpdateProductRequestToJson(
  _UpdateProductRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'unitPrice': instance.unitPrice,
  'description': instance.description,
  'tagIds': instance.tagIds?.toList(),
  'ingredientMap': instance.ingredientMap,
  'images': instance.images?.map((k, e) => MapEntry(k.toString(), e)),
  'availableAtEveryBranch': instance.availableAtEveryBranch,
  'excludedBranchIds': instance.excludedBranchIds?.toList(),
  'status': _$ProductStatusEnumMap[instance.status],
};

const _$ProductStatusEnumMap = {
  ProductStatus.ACTIVE: 'ACTIVE',
  ProductStatus.INACTIVE: 'INACTIVE',
};
