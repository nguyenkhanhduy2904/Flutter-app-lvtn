// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSummaryResponse _$ProductSummaryResponseFromJson(
  Map<String, dynamic> json,
) => _ProductSummaryResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  unitPrice: const DecimalConverter().fromJson(json['unitPrice'] as num),
  status: $enumDecode(_$ProductStatusEnumMap, json['status']),
  tagIds: (json['tagIds'] as List<dynamic>).map((e) => e as String).toSet(),
  thumbnailImageUrl: json['thumbnailImageUrl'] as String?,
);

Map<String, dynamic> _$ProductSummaryResponseToJson(
  _ProductSummaryResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
  'status': _$ProductStatusEnumMap[instance.status]!,
  'tagIds': instance.tagIds.toList(),
  'thumbnailImageUrl': instance.thumbnailImageUrl,
};

const _$ProductStatusEnumMap = {
  ProductStatus.ACTIVE: 'ACTIVE',
  ProductStatus.INACTIVE: 'INACTIVE',
};
