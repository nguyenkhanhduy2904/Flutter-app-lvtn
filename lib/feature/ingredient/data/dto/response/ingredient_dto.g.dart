// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngredientDto _$IngredientDtoFromJson(Map<String, dynamic> json) =>
    _IngredientDto(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      unit: json['unit'] as String,
      status: $enumDecodeNullable(_$IngredientStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$IngredientDtoToJson(_IngredientDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'unit': instance.unit,
      'status': _$IngredientStatusEnumMap[instance.status],
    };

const _$IngredientStatusEnumMap = {
  IngredientStatus.ACTIVE: 'ACTIVE',
  IngredientStatus.INACTIVE: 'INACTIVE',
};
