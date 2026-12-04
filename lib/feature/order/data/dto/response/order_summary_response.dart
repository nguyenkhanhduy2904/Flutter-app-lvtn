import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'order_summary_response.freezed.dart';
part 'order_summary_response.g.dart';

@freezed
abstract class OrderSummaryResponse with _$OrderSummaryResponse {
  const factory OrderSummaryResponse({
    required String orderId,
    required OrderStatus status,
    @DecimalConverter() required Decimal finalPrice,
    required PaymentMethod paymentMethod,
    required PaymentStatus paymentStatus,
    @UtcDateTimeConverter() required DateTime createdAt,
  }) = _OrderSummaryResponse;

  factory OrderSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderSummaryResponseFromJson(json);
}
