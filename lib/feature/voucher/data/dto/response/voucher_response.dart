import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'voucher_response.freezed.dart';
part 'voucher_response.g.dart';

@freezed
abstract class VoucherResponse with _$VoucherResponse {
  const factory VoucherResponse({
    required String voucherId,
    required String voucherName,
    required String voucherCode,
    String? description,
    required String voucherStatus,
    required VoucherType voucherType,
    required VoucherTarget voucherTarget,
    @UtcDateTimeConverter() required DateTime startAt,
    @UtcDateTimeConverter() required DateTime endAt,
    required String? userVoucherStatus,
    required String? userVoucherId
  }) = _VoucherResponse;

  factory VoucherResponse.fromJson(Map<String, dynamic> json) =>
      _$VoucherResponseFromJson(json);
}
