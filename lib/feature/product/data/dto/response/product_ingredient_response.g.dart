// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_ingredient_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductIngredientResponse _$ProductIngredientResponseFromJson(
  Map<String, dynamic> json,
) => _ProductIngredientResponse(
  id: json['id'] as String,
  ingredient: IngredientDto.fromJson(
    json['ingredient'] as Map<String, dynamic>,
  ),
  quantity: (json['quantity'] as num).toDouble(),
);

Map<String, dynamic> _$ProductIngredientResponseToJson(
  _ProductIngredientResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'ingredient': instance.ingredient,
  'quantity': instance.quantity,
};
