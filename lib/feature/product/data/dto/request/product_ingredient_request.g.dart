// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_ingredient_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductIngredientRequest _$ProductIngredientRequestFromJson(
  Map<String, dynamic> json,
) => _ProductIngredientRequest(
  quantity: Decimal.fromJson(json['quantity'] as String),
  ingredientId: json['ingredientId'] as String,
);

Map<String, dynamic> _$ProductIngredientRequestToJson(
  _ProductIngredientRequest instance,
) => <String, dynamic>{
  'quantity': instance.quantity,
  'ingredientId': instance.ingredientId,
};
