import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';
import 'package:restaurant_app_fe/share/converter/decimal_map_converter.dart';

part 'preview_voucher_dto.freezed.dart';
part 'preview_voucher_dto.g.dart';

enum VoucherType {
  FIXED_OFF_ORDER,
  //    FIXED_OF_TAGS,
  //    FIXED_OF_PRODUCTS,
  PERCENTAGE_OFF_ORDER,
  //    PERCENTAGE_OF_TAGS,
  //    PERCENTAGE_OF_PRODUCTS
}

enum VoucherApplyStatus { APPLIED, REJECTED }

enum VoucherRejectReason { EXPIRED, ALREADY_USED, NOT_OWNED, CONFLICT }

@freezed
abstract class PreviewVoucherDto with _$PreviewVoucherDto {
  const factory PreviewVoucherDto({
    required String userVoucherId,
    required String name,
    String? desc,
    required VoucherType type, // temp, might change later
    required VoucherApplyStatus status,
    @DecimalConverter() required Decimal totalDiscountAmount,
    @DecimalMapConverter()
    required Map<String, Decimal>
    discountAmountByLineId, // lineId -> discountAmount
    required VoucherRejectReason rejectReason,
    String? message,
  }) = _PreviewVoucherDto;

  factory PreviewVoucherDto.fromJson(Map<String, dynamic> json) =>
      _$PreviewVoucherDtoFromJson(json);
}
