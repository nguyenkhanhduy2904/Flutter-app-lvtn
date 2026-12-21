import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'order_create_response.freezed.dart';
part 'order_create_response.g.dart';

@freezed
abstract class OrderCreateResponse with _$OrderCreateResponse {
  const factory OrderCreateResponse({
    required String orderId,
    required String message,
    @UtcDateTimeConverter() DateTime? createdAt,
    @DecimalConverter() required Decimal totalPrice,
    @DecimalConverter() required Decimal discountedAmount,
    @DecimalConverter() required Decimal deliveryFee,
    @DecimalConverter() required Decimal deliveryDiscount,
    String? vnpayUrl
  }) = _OrderCreateResponse;

  factory OrderCreateResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderCreateResponseFromJson(json);
}


