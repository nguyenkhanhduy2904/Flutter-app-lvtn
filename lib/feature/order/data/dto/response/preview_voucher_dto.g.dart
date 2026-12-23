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
      rejectReason: $enumDecodeNullable(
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
      'rejectReason': _$VoucherRejectReasonEnumMap[instance.rejectReason],
      'message': instance.message,
    };

const _$VoucherTypeEnumMap = {
  VoucherType.FIXED_OFF_ORDER: 'FIXED_OFF_ORDER',
  VoucherType.PERCENTAGE_OFF_ORDER: 'PERCENTAGE_OFF_ORDER',
  VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM:
      'DELIVERY_FLAT_DISCOUNT_UNDER_KM',
};

const _$VoucherApplyStatusEnumMap = {
  VoucherApplyStatus.APPLICABLE: 'APPLICABLE',
  VoucherApplyStatus.REJECTED: 'REJECTED',
};

const _$VoucherRejectReasonEnumMap = {
  VoucherRejectReason.EXPIRED: 'EXPIRED',
  VoucherRejectReason.ALREADY_USED: 'ALREADY_USED',
  VoucherRejectReason.NOT_OWNED: 'NOT_OWNED',
  VoucherRejectReason.CONFLICT: 'CONFLICT',
  VoucherRejectReason.INACTIVE: 'INACTIVE',
  VoucherRejectReason.NOT_STARTED: 'NOT_STARTED',
  VoucherRejectReason.WRONG_TARGET: 'WRONG_TARGET',
  VoucherRejectReason.REJECTED: 'REJECTED',
  VoucherRejectReason.FAILED_TO_APPLY: 'FAILED_TO_APPLY',
};
