// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_size_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSizeResponse _$ProductSizeResponseFromJson(Map<String, dynamic> json) =>
    _ProductSizeResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      additionPrice: const DecimalConverter().fromJson(
        json['additionPrice'] as num,
      ),
      ingredients: (json['ingredients'] as List<dynamic>)
          .map(
            (e) =>
                ProductIngredientResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$ProductSizeResponseToJson(
  _ProductSizeResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'additionPrice': const DecimalConverter().toJson(instance.additionPrice),
  'ingredients': instance.ingredients,
};
