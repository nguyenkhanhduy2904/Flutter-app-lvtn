// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_voucher_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateVoucherRequest _$CreateVoucherRequestFromJson(
  Map<String, dynamic> json,
) => _CreateVoucherRequest(
  voucherName: json['voucherName'] as String,
  voucherType: $enumDecode(_$VoucherTypeEnumMap, json['voucherType']),
  voucherTarget: $enumDecode(_$VoucherTargetEnumMap, json['voucherTarget']),
  description: json['description'] as String?,
  code: json['code'] as String,
  startAt: const UtcDateTimeConverter().fromJson(json['startAt'] as String),
  endAt: const UtcDateTimeConverter().fromJson(json['endAt'] as String),
  maxClaim: (json['maxClaim'] as num?)?.toInt(),
  params: (json['params'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, e as Object),
  ),
);

Map<String, dynamic> _$CreateVoucherRequestToJson(
  _CreateVoucherRequest instance,
) => <String, dynamic>{
  'voucherName': instance.voucherName,
  'voucherType': _$VoucherTypeEnumMap[instance.voucherType]!,
  'voucherTarget': _$VoucherTargetEnumMap[instance.voucherTarget]!,
  'description': instance.description,
  'code': instance.code,
  'startAt': const UtcDateTimeConverter().toJson(instance.startAt),
  'endAt': const UtcDateTimeConverter().toJson(instance.endAt),
  'maxClaim': instance.maxClaim,
  'params': instance.params,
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
