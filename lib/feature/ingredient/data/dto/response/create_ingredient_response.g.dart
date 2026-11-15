// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_ingredient_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateIngredientResponse _$CreateIngredientResponseFromJson(
  Map<String, dynamic> json,
) => _CreateIngredientResponse(
  ingredientDto: IngredientDto.fromJson(
    json['ingredientDto'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$CreateIngredientResponseToJson(
  _CreateIngredientResponse instance,
) => <String, dynamic>{'ingredientDto': instance.ingredientDto};
