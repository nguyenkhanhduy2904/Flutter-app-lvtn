// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_ingredient_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportIngredientRequest _$ImportIngredientRequestFromJson(
  Map<String, dynamic> json,
) => _ImportIngredientRequest(
  ingredientId: json['ingredientId'] as String,
  branchId: json['branchId'] as String,
  quantity: const DecimalConverter().fromJson(json['quantity'] as num),
);

Map<String, dynamic> _$ImportIngredientRequestToJson(
  _ImportIngredientRequest instance,
) => <String, dynamic>{
  'ingredientId': instance.ingredientId,
  'branchId': instance.branchId,
  'quantity': const DecimalConverter().toJson(instance.quantity),
};
