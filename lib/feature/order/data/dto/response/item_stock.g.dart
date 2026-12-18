// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_stock.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemStock _$ItemStockFromJson(Map<String, dynamic> json) => _ItemStock(
  enoughIngredient: json['enoughIngredient'] as bool,
  missingIngredients: (json['missingIngredients'] as List<dynamic>)
      .map((e) => e as String?)
      .toList(),
);

Map<String, dynamic> _$ItemStockToJson(_ItemStock instance) =>
    <String, dynamic>{
      'enoughIngredient': instance.enoughIngredient,
      'missingIngredients': instance.missingIngredients,
    };
