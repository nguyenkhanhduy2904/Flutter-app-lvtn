// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickable_voucher.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PickableVoucher _$PickableVoucherFromJson(
  Map<String, dynamic> json,
) => _PickableVoucher(
  voucher: VoucherResponse.fromJson(json['voucher'] as Map<String, dynamic>),
  isPickable: json['isPickable'] as bool,
  reason: $enumDecodeNullable(_$PickableVoucherReasonEnumMap, json['reason']),
);

Map<String, dynamic> _$PickableVoucherToJson(_PickableVoucher instance) =>
    <String, dynamic>{
      'voucher': instance.voucher,
      'isPickable': instance.isPickable,
      'reason': _$PickableVoucherReasonEnumMap[instance.reason],
    };

const _$PickableVoucherReasonEnumMap = {
  PickableVoucherReason.expired: 'expired',
  PickableVoucherReason.notStarted: 'notStarted',
};
