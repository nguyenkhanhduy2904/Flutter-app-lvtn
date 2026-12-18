// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_voucher_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClaimVoucherResponse _$ClaimVoucherResponseFromJson(
  Map<String, dynamic> json,
) => _ClaimVoucherResponse(
  voucherName: json['voucherName'] as String,
  voucherType: $enumDecode(_$VoucherTypeEnumMap, json['voucherType']),
  startAt: const UtcDateTimeConverter().fromJson(json['startAt'] as String),
  endAt: const UtcDateTimeConverter().fromJson(json['endAt'] as String),
  status: json['status'] as String,
  voucherTarget: $enumDecode(_$VoucherTargetEnumMap, json['voucherTarget']),
);

Map<String, dynamic> _$ClaimVoucherResponseToJson(
  _ClaimVoucherResponse instance,
) => <String, dynamic>{
  'voucherName': instance.voucherName,
  'voucherType': _$VoucherTypeEnumMap[instance.voucherType]!,
  'startAt': const UtcDateTimeConverter().toJson(instance.startAt),
  'endAt': const UtcDateTimeConverter().toJson(instance.endAt),
  'status': instance.status,
  'voucherTarget': _$VoucherTargetEnumMap[instance.voucherTarget]!,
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
