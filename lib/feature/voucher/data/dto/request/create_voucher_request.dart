import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'create_voucher_request.freezed.dart';
part 'create_voucher_request.g.dart';

@freezed
abstract class CreateVoucherRequest with _$CreateVoucherRequest {
  const factory CreateVoucherRequest({
    required String voucherName,
    required VoucherType voucherType,
    required VoucherTarget voucherTarget,
    String? description,
    required String code,
    @UtcDateTimeConverter() required DateTime startAt,
    @UtcDateTimeConverter() required DateTime endAt,
    int? maxClaim,
    required Map<String, Object> params,
  }) = _CreateVoucherRequest;

  factory CreateVoucherRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateVoucherRequestFromJson(json);
}
