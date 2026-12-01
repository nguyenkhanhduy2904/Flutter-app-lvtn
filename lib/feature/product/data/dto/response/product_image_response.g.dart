// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_image_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductImageResponse _$ProductImageResponseFromJson(
  Map<String, dynamic> json,
) => _ProductImageResponse(
  id: json['id'] as String,
  imageUrl: json['imageUrl'] as String,
  displayOrder: (json['displayOrder'] as num).toInt(),
);

Map<String, dynamic> _$ProductImageResponseToJson(
  _ProductImageResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'imageUrl': instance.imageUrl,
  'displayOrder': instance.displayOrder,
};
