// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_ingredient_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BranchIngredientDto _$BranchIngredientDtoFromJson(Map<String, dynamic> json) =>
    _BranchIngredientDto(
      ingredient: IngredientDto.fromJson(
        json['ingredient'] as Map<String, dynamic>,
      ),
      quantity: const DecimalConverter().fromJson(json['quantity'] as num),
      status: json['status'] as String,
    );

Map<String, dynamic> _$BranchIngredientDtoToJson(
  _BranchIngredientDto instance,
) => <String, dynamic>{
  'ingredient': instance.ingredient,
  'quantity': const DecimalConverter().toJson(instance.quantity),
  'status': instance.status,
};
