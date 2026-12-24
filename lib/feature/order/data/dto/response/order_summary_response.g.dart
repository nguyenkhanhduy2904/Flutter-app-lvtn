// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderSummaryResponse _$OrderSummaryResponseFromJson(
  Map<String, dynamic> json,
) => _OrderSummaryResponse(
  orderId: json['orderId'] as String,
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  finalPrice: const DecimalConverter().fromJson(json['finalPrice'] as num),
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
  paymentStatus: $enumDecode(_$PaymentStatusEnumMap, json['paymentStatus']),
  createdAt: const UtcDateTimeConverter().fromJson(json['createdAt'] as String),
);

Map<String, dynamic> _$OrderSummaryResponseToJson(
  _OrderSummaryResponse instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'finalPrice': const DecimalConverter().toJson(instance.finalPrice),
  'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus]!,
  'createdAt': const UtcDateTimeConverter().toJson(instance.createdAt),
};

const _$OrderStatusEnumMap = {
  OrderStatus.PENDING: 'PENDING',
  OrderStatus.REJECTED: 'REJECTED',
  OrderStatus.CANCELLED: 'CANCELLED',
  OrderStatus.PREPARING: 'PREPARING',
  OrderStatus.DELIVERING: 'DELIVERING',
  OrderStatus.COMPLETED: 'COMPLETED',
  OrderStatus.DELIVERY_FAILED: 'DELIVERY_FAILED',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.COD: 'COD',
  PaymentMethod.VN_PAY: 'VN_PAY',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.PENDING: 'PENDING',
  PaymentStatus.COMPLETED: 'COMPLETED',
  PaymentStatus.CANCELLED: 'CANCELLED',
  PaymentStatus.FAILED: 'FAILED',
};
