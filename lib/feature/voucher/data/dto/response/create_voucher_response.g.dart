// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_voucher_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateVoucherResponse _$CreateVoucherResponseFromJson(
  Map<String, dynamic> json,
) => _CreateVoucherResponse(
  voucherId: json['voucherId'] as String,
  voucherCode: json['voucherCode'] as String,
  voucherName: json['voucherName'] as String,
  desc: json['desc'] as String?,
  type: $enumDecode(_$VoucherTypeEnumMap, json['type']),
  target: $enumDecode(_$VoucherTargetEnumMap, json['target']),
  startAt: const UtcDateTimeConverter().fromJson(json['startAt'] as String),
  endAt: const UtcDateTimeConverter().fromJson(json['endAt'] as String),
  status: json['status'] as String,
);

Map<String, dynamic> _$CreateVoucherResponseToJson(
  _CreateVoucherResponse instance,
) => <String, dynamic>{
  'voucherId': instance.voucherId,
  'voucherCode': instance.voucherCode,
  'voucherName': instance.voucherName,
  'desc': instance.desc,
  'type': _$VoucherTypeEnumMap[instance.type]!,
  'target': _$VoucherTargetEnumMap[instance.target]!,
  'startAt': const UtcDateTimeConverter().toJson(instance.startAt),
  'endAt': const UtcDateTimeConverter().toJson(instance.endAt),
  'status': instance.status,
};

const _$VoucherTypeEnumMap = {
  VoucherType.FIXED_OFF_ORDER: 'FIXED_OFF_ORDER',
  VoucherType.PERCENTAGE_OFF_ORDER: 'PERCENTAGE_OFF_ORDER',
  VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM:
      'DELIVERY_FLAT_DISCOUNT_UNDER_KM',
};

const _$VoucherTargetEnumMap = {
  VoucherTarget.ORDER: 'ORDER',
  VoucherTarget.DELIVERY: 'DELIVERY',
};
