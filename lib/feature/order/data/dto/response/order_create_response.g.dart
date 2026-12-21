// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_create_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderCreateResponse _$OrderCreateResponseFromJson(Map<String, dynamic> json) =>
    _OrderCreateResponse(
      orderId: json['orderId'] as String,
      message: json['message'] as String,
      createdAt: _$JsonConverterFromJson<String, DateTime>(
        json['createdAt'],
        const UtcDateTimeConverter().fromJson,
      ),
      totalPrice: const DecimalConverter().fromJson(json['totalPrice'] as num),
      discountedAmount: const DecimalConverter().fromJson(
        json['discountedAmount'] as num,
      ),
      deliveryFee: const DecimalConverter().fromJson(
        json['deliveryFee'] as num,
      ),
      deliveryDiscount: const DecimalConverter().fromJson(
        json['deliveryDiscount'] as num,
      ),
      vnpayUrl: json['vnpayUrl'] as String?,
    );

Map<String, dynamic> _$OrderCreateResponseToJson(
  _OrderCreateResponse instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'message': instance.message,
  'createdAt': _$JsonConverterToJson<String, DateTime>(
    instance.createdAt,
    const UtcDateTimeConverter().toJson,
  ),
  'totalPrice': const DecimalConverter().toJson(instance.totalPrice),
  'discountedAmount': const DecimalConverter().toJson(
    instance.discountedAmount,
  ),
  'deliveryFee': const DecimalConverter().toJson(instance.deliveryFee),
  'deliveryDiscount': const DecimalConverter().toJson(
    instance.deliveryDiscount,
  ),
  'vnpayUrl': instance.vnpayUrl,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
