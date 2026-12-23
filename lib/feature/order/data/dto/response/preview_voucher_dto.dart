import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';
import 'package:restaurant_app_fe/share/converter/decimal_map_converter.dart';

part 'preview_voucher_dto.freezed.dart';
part 'preview_voucher_dto.g.dart';

enum VoucherApplyStatus { APPLICABLE, REJECTED }

enum VoucherRejectReason {
  EXPIRED,
  ALREADY_USED,
  NOT_OWNED,
  CONFLICT,
  INACTIVE,
  NOT_STARTED,
  WRONG_TARGET,
  REJECTED,
  FAILED_TO_APPLY,
}

@freezed
abstract class PreviewVoucherDto with _$PreviewVoucherDto {
  const factory PreviewVoucherDto({
    required String userVoucherId,
    required String name,
    String? desc,
    required VoucherType type, // temp, might change later
    required VoucherApplyStatus status,
    @DecimalConverter() required Decimal totalDiscountAmount,

    VoucherRejectReason? rejectReason,
    String? message,
  }) = _PreviewVoucherDto;

  factory PreviewVoucherDto.fromJson(Map<String, dynamic> json) =>
      _$PreviewVoucherDtoFromJson(json);
}
