import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_option_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'cart_item.freezed.dart';
part 'cart_item.g.dart';

@freezed
abstract class CartItem with _$CartItem {
  const CartItem._(); // required for the getter
  @JsonSerializable(explicitToJson: true)
  const factory CartItem({
    required String productId,
    required String name, // snapshot for display
    required String unitPrice, // store Decimal as String to avoid float errors
    String? imageUrl,
    required int quantity,
    String? note,
    String? sizeId,
    String? sizeName,
    @DecimalConverter() required Decimal additionPrice,

    @Default([]) List<OptionChoices> ls,
  }) = _CartItem;

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);

  String get lineKey {
    final picked = ls.map((o) => '${o.optionId}:${o.itemId}').toList()..sort();
    return [productId, sizeId ?? '', picked.join(','), note ?? ''].join('|');
  }
}

@freezed
abstract class OptionChoices with _$OptionChoices {
  const factory OptionChoices({
    required String optionId,
    required String optionName,
    required String itemId,
    required String itemName,
  }) = _OptionChoices;

  factory OptionChoices.fromJson(Map<String, dynamic> json) =>
      _$OptionChoicesFromJson(json);
}
