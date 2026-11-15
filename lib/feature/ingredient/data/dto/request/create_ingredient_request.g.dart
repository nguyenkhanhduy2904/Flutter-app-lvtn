// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_ingredient_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateIngredientRequest _$CreateIngredientRequestFromJson(
  Map<String, dynamic> json,
) => _CreateIngredientRequest(
  name: json['name'] as String,
  description: json['description'] as String?,
  unit: json['unit'] as String,
);

Map<String, dynamic> _$CreateIngredientRequestToJson(
  _CreateIngredientRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'unit': instance.unit,
};
