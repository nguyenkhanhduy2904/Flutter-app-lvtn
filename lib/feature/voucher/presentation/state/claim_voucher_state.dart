import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/claim_voucher_response.dart';

part 'claim_voucher_state.freezed.dart';
part 'claim_voucher_state.g.dart';

enum ClaimVoucherStatus { idle, submitting, failure, success }

@freezed
abstract class ClaimVoucherState with _$ClaimVoucherState {
  const factory ClaimVoucherState({
    @Default(ClaimVoucherStatus.idle) ClaimVoucherStatus claimStatus,
    String? errorMessage,
    ClaimVoucherResponse? response,
  }) = _ClaimVoucherState;

  factory ClaimVoucherState.fromJson(Map<String, dynamic> json) =>
      _$ClaimVoucherStateFromJson(json);
}
