import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';

part 'pickable_voucher.freezed.dart';
part 'pickable_voucher.g.dart';

/// Why a voucher cannot be picked.
enum PickableVoucherReason { expired, notStarted }

@freezed
abstract class PickableVoucher with _$PickableVoucher {
  const factory PickableVoucher({
    required VoucherResponse voucher,
    required bool isPickable,
    PickableVoucherReason? reason,
  }) = _PickableVoucher;

  factory PickableVoucher.fromJson(Map<String, dynamic> json) =>
      _$PickableVoucherFromJson(json);
}
