// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentDto _$PaymentDtoFromJson(Map<String, dynamic> json) => _PaymentDto(
  paymentId: json['paymentId'] as String,
  paymentStatus: $enumDecode(_$PaymentStatusEnumMap, json['paymentStatus']),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
  transactionRef: json['transactionRef'] as String?,
  updatedAt: const UtcDateTimeConverter().fromJson(json['updatedAt'] as String),
  refundStatus: json['refundStatus'] as String?,
);

Map<String, dynamic> _$PaymentDtoToJson(_PaymentDto instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus]!,
      'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'transactionRef': instance.transactionRef,
      'updatedAt': const UtcDateTimeConverter().toJson(instance.updatedAt),
      'refundStatus': instance.refundStatus,
    };

const _$PaymentStatusEnumMap = {
  PaymentStatus.PENDING: 'PENDING',
  PaymentStatus.COMPLETED: 'COMPLETED',
  PaymentStatus.CANCELLED: 'CANCELLED',
  PaymentStatus.FAILED: 'FAILED',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.COD: 'COD',
  PaymentMethod.VN_PAY: 'VN_PAY',
};
