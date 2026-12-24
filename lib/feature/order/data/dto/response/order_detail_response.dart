import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/payment_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'order_detail_response.freezed.dart';
part 'order_detail_response.g.dart';

@freezed
abstract class OrderDetailResponse with _$OrderDetailResponse {
  const factory OrderDetailResponse({
    required String orderId,
    required String userId,
    required String branchId,
    @DecimalConverter() required Decimal priceBeforeDiscount,
    required int totalItemCount,
    required OrderStatus status,
    required String? address,
    required double longitude,
    required double latitude,
    @UtcDateTimeConverter() required DateTime createdAt,
    required String contactPhone,
    required String contactName,
    @DecimalConverter() required Decimal deliveryFee,
    @DecimalConverter() required Decimal deliveryDiscount,
    @DecimalConverter() required Decimal orderDiscount,
    VoucherResponse? userOrderVoucher,
    VoucherResponse? deliveryVoucher,
    @DecimalConverter() required Decimal finalPrice,
    required PaymentDto paymentDto,
    @Default([]) List<Order2ItemDto> items,
    @Default(0) double km,
  }) = _OrderDetailResponse;

  factory OrderDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailResponseFromJson(json);
}
