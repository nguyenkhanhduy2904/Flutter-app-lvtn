import 'package:freezed_annotation/freezed_annotation.dart';

part 'claim_voucher_request.freezed.dart';
part 'claim_voucher_request.g.dart';

@freezed
abstract class ClaimVoucherRequest with _$ClaimVoucherRequest {
  const factory ClaimVoucherRequest({required String code}) =
      _ClaimVoucherRequest;

  factory ClaimVoucherRequest.fromJson(Map<String, dynamic> json) =>
      _$ClaimVoucherRequestFromJson(json);
}
