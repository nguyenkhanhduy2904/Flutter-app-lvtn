// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductResponse _$ProductResponseFromJson(Map<String, dynamic> json) =>
    _ProductResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      unitPrice: const DecimalConverter().fromJson(json['unitPrice'] as num),
      description: json['description'] as String,
      status: json['status'] as String,
      tagIds: (json['tagIds'] as List<dynamic>).map((e) => e as String).toSet(),
      images: (json['images'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(int.parse(k), e as String?),
      ),
      ingredientMap: (json['ingredientMap'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
    );

Map<String, dynamic> _$ProductResponseToJson(_ProductResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'unitPrice': const DecimalConverter().toJson(instance.unitPrice),
      'description': instance.description,
      'status': instance.status,
      'tagIds': instance.tagIds.toList(),
      'images': instance.images?.map((k, e) => MapEntry(k.toString(), e)),
      'ingredientMap': instance.ingredientMap,
    };
