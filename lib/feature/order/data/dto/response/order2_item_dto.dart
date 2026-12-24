import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/item_stock.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'order2_item_dto.freezed.dart';
part 'order2_item_dto.g.dart';

@freezed
abstract class Order2ItemDto with _$Order2ItemDto {
  const factory Order2ItemDto({
    required String id,
    required String name,
    required int quantity,
    @DecimalConverter() required Decimal subTotal,
    @DecimalConverter() required Decimal discounted,
    @DecimalConverter() required Decimal unitPrice,
    required String productId,
    String? note,
    required String size,
    @DecimalConverter() required Decimal additionPrice,
    @Default([]) List<String> optionItemNames,
    String? thumbnailUrl,
    ItemStock? itemStock,
    // True once this order line has a review; it can't be reviewed again.
    @Default(false) bool reviewed,
  }) = _Order2ItemDto;

  factory Order2ItemDto.fromJson(Map<String, dynamic> json) =>
      _$Order2ItemDtoFromJson(json);
}
