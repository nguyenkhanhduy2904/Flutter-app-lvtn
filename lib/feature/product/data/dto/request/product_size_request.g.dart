// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_size_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSizeRequest _$ProductSizeRequestFromJson(Map<String, dynamic> json) =>
    _ProductSizeRequest(
      name: json['name'] as String,
      additionalPrice: Decimal.fromJson(json['additionalPrice'] as String),
      ingredients: (json['ingredients'] as List<dynamic>)
          .map(
            (e) => ProductIngredientRequest.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$ProductSizeRequestToJson(_ProductSizeRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'additionalPrice': instance.additionalPrice,
      'ingredients': instance.ingredients,
    };
