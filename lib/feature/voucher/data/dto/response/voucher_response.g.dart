// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoucherResponse _$VoucherResponseFromJson(Map<String, dynamic> json) =>
    _VoucherResponse(
      voucherId: json['voucherId'] as String,
      voucherName: json['voucherName'] as String,
      voucherCode: json['voucherCode'] as String,
      description: json['description'] as String?,
      voucherStatus: json['voucherStatus'] as String,
      voucherType: $enumDecode(_$VoucherTypeEnumMap, json['voucherType']),
      voucherTarget: $enumDecode(_$VoucherTargetEnumMap, json['voucherTarget']),
      startAt: const UtcDateTimeConverter().fromJson(json['startAt'] as String),
      endAt: const UtcDateTimeConverter().fromJson(json['endAt'] as String),
      userVoucherStatus: json['userVoucherStatus'] as String?,
      userVoucherId: json['userVoucherId'] as String?,
    );

Map<String, dynamic> _$VoucherResponseToJson(_VoucherResponse instance) =>
    <String, dynamic>{
      'voucherId': instance.voucherId,
      'voucherName': instance.voucherName,
      'voucherCode': instance.voucherCode,
      'description': instance.description,
      'voucherStatus': instance.voucherStatus,
      'voucherType': _$VoucherTypeEnumMap[instance.voucherType]!,
      'voucherTarget': _$VoucherTargetEnumMap[instance.voucherTarget]!,
      'startAt': const UtcDateTimeConverter().toJson(instance.startAt),
      'endAt': const UtcDateTimeConverter().toJson(instance.endAt),
      'userVoucherStatus': instance.userVoucherStatus,
      'userVoucherId': instance.userVoucherId,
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
