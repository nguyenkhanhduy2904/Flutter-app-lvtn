import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'payment_dto.freezed.dart';
part 'payment_dto.g.dart';

@freezed
abstract class PaymentDto with _$PaymentDto {
  const factory PaymentDto({
    required String paymentId,
    required PaymentStatus paymentStatus,
    required PaymentMethod paymentMethod,
    String? transactionRef,
    @UtcDateTimeConverter() required DateTime updatedAt,
    String? refundStatus,
  }) = _PaymentDto;

  factory PaymentDto.fromJson(Map<String, dynamic> json) =>
      _$PaymentDtoFromJson(json);
}
