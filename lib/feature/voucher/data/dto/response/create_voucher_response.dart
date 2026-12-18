import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'create_voucher_response.freezed.dart';
part 'create_voucher_response.g.dart';

@freezed
abstract class CreateVoucherResponse with _$CreateVoucherResponse {
  const factory CreateVoucherResponse({
    required String voucherId,
    required String voucherCode,
    required String voucherName,
    String? desc,
    required VoucherType type,
    required VoucherTarget target,
    @UtcDateTimeConverter() required DateTime startAt,
    @UtcDateTimeConverter() required DateTime endAt,
    required String status,
  }) = _CreateVoucherResponse;

  factory CreateVoucherResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateVoucherResponseFromJson(json);
}
