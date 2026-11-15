// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductRequest _$CreateProductRequestFromJson(
  Map<String, dynamic> json,
) => _CreateProductRequest(
  name: json['name'] as String,
  unitPrice: Decimal.fromJson(json['unitPrice'] as String),
  description: json['description'] as String?,
  tagIds: (json['tagIds'] as List<dynamic>).map((e) => e as String).toSet(),
  ingredientMap: (json['ingredientMap'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toDouble()),
  ),
  images: (json['images'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(int.parse(k), e as String),
  ),
  availableAtEveryBranch: json['availableAtEveryBranch'] as bool,
  excludedBranchIds: (json['excludedBranchIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toSet(),
);

Map<String, dynamic> _$CreateProductRequestToJson(
  _CreateProductRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'unitPrice': instance.unitPrice,
  'description': instance.description,
  'tagIds': instance.tagIds.toList(),
  'ingredientMap': instance.ingredientMap,
  'images': instance.images?.map((k, e) => MapEntry(k.toString(), e)),
  'availableAtEveryBranch': instance.availableAtEveryBranch,
  'excludedBranchIds': instance.excludedBranchIds?.toList(),
};
