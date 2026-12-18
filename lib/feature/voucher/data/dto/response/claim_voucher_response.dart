import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'claim_voucher_response.freezed.dart';
part 'claim_voucher_response.g.dart';

@freezed
abstract class ClaimVoucherResponse with _$ClaimVoucherResponse {
  const factory ClaimVoucherResponse({
    required String voucherName,
    required VoucherType voucherType,
    @UtcDateTimeConverter() required DateTime startAt,
    @UtcDateTimeConverter() required DateTime endAt,
    required String status,
    required VoucherTarget voucherTarget,
  }) = _ClaimVoucherResponse;

  factory ClaimVoucherResponse.fromJson(Map<String, dynamic> json) =>
      _$ClaimVoucherResponseFromJson(json);
}
