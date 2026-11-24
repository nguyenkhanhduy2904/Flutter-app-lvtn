// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngredientListRequest _$IngredientListRequestFromJson(
  Map<String, dynamic> json,
) => _IngredientListRequest(
  ingredientIds:
      (json['ingredientIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$IngredientListRequestToJson(
  _IngredientListRequest instance,
) => <String, dynamic>{'ingredientIds': instance.ingredientIds};
