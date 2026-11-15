// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_ingredient_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateIngredientRequest _$UpdateIngredientRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateIngredientRequest(
  name: json['name'] as String?,
  description: json['description'] as String?,
  unit: json['unit'] as String?,
  status: $enumDecodeNullable(_$IngredientStatusEnumMap, json['status']),
);

Map<String, dynamic> _$UpdateIngredientRequestToJson(
  _UpdateIngredientRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'unit': instance.unit,
  'status': _$IngredientStatusEnumMap[instance.status],
};

const _$IngredientStatusEnumMap = {
  IngredientStatus.ACTIVE: 'ACTIVE',
  IngredientStatus.INACTIVE: 'INACTIVE',
};
