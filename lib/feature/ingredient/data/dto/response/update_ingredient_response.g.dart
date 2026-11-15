// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_ingredient_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateIngredientResponse _$UpdateIngredientResponseFromJson(
  Map<String, dynamic> json,
) => _UpdateIngredientResponse(
  ingredientDto: IngredientDto.fromJson(
    json['ingredientDto'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$UpdateIngredientResponseToJson(
  _UpdateIngredientResponse instance,
) => <String, dynamic>{'ingredientDto': instance.ingredientDto};
