// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preview_voucher_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PreviewVoucherDto _$PreviewVoucherDtoFromJson(Map<String, dynamic> json) =>
    _PreviewVoucherDto(
      userVoucherId: json['userVoucherId'] as String,
      name: json['name'] as String,
      desc: json['desc'] as String?,
      type: $enumDecode(_$VoucherTypeEnumMap, json['type']),
      status: $enumDecode(_$VoucherApplyStatusEnumMap, json['status']),
      totalDiscountAmount: const DecimalConverter().fromJson(
        json['totalDiscountAmount'] as num,
      ),
      discountAmountByLineId: const DecimalMapConverter().fromJson(
        json['discountAmountByLineId'] as Map<String, dynamic>,
      ),
      rejectReason: $enumDecode(
        _$VoucherRejectReasonEnumMap,
        json['rejectReason'],
      ),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$PreviewVoucherDtoToJson(_PreviewVoucherDto instance) =>
    <String, dynamic>{
      'userVoucherId': instance.userVoucherId,
      'name': instance.name,
      'desc': instance.desc,
      'type': _$VoucherTypeEnumMap[instance.type]!,
      'status': _$VoucherApplyStatusEnumMap[instance.status]!,
      'totalDiscountAmount': const DecimalConverter().toJson(
        instance.totalDiscountAmount,
      ),
      'discountAmountByLineId': const DecimalMapConverter().toJson(
        instance.discountAmountByLineId,
      ),
      'rejectReason': _$VoucherRejectReasonEnumMap[instance.rejectReason]!,
      'message': instance.message,
    };

const _$VoucherTypeEnumMap = {
  VoucherType.FIXED_OFF_ORDER: 'FIXED_OFF_ORDER',
  VoucherType.PERCENTAGE_OFF_ORDER: 'PERCENTAGE_OFF_ORDER',
};

const _$VoucherApplyStatusEnumMap = {
  VoucherApplyStatus.APPLIED: 'APPLIED',
  VoucherApplyStatus.REJECTED: 'REJECTED',
};

const _$VoucherRejectReasonEnumMap = {
  VoucherRejectReason.EXPIRED: 'EXPIRED',
  VoucherRejectReason.ALREADY_USED: 'ALREADY_USED',
  VoucherRejectReason.NOT_OWNED: 'NOT_OWNED',
  VoucherRejectReason.CONFLICT: 'CONFLICT',
};
