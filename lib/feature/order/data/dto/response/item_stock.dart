import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_stock.freezed.dart';
part 'item_stock.g.dart';

@freezed
abstract class ItemStock with _$ItemStock {
  const factory ItemStock({
    required bool enoughIngredient,
    required List<String?> missingIngredients,
  }) = _ItemStock;

  factory ItemStock.fromJson(Map<String, dynamic> json) =>
      _$ItemStockFromJson(json);
}
