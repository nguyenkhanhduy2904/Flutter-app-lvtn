// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderDetailResponse _$OrderDetailResponseFromJson(
  Map<String, dynamic> json,
) => _OrderDetailResponse(
  orderId: json['orderId'] as String,
  userId: json['userId'] as String,
  branchId: json['branchId'] as String,
  priceBeforeDiscount: const DecimalConverter().fromJson(
    json['priceBeforeDiscount'] as num,
  ),
  totalItemCount: (json['totalItemCount'] as num).toInt(),
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  address: json['address'] as String?,
  longitude: (json['longitude'] as num).toDouble(),
  latitude: (json['latitude'] as num).toDouble(),
  createdAt: const UtcDateTimeConverter().fromJson(json['createdAt'] as String),
  contactPhone: json['contactPhone'] as String,
  contactName: json['contactName'] as String,
  deliveryFee: const DecimalConverter().fromJson(json['deliveryFee'] as num),
  deliveryDiscount: const DecimalConverter().fromJson(
    json['deliveryDiscount'] as num,
  ),
  orderDiscount: const DecimalConverter().fromJson(
    json['orderDiscount'] as num,
  ),
  userOrderVoucher: json['userOrderVoucher'] == null
      ? null
      : VoucherResponse.fromJson(
          json['userOrderVoucher'] as Map<String, dynamic>,
        ),
  deliveryVoucher: json['deliveryVoucher'] == null
      ? null
      : VoucherResponse.fromJson(
          json['deliveryVoucher'] as Map<String, dynamic>,
        ),
  finalPrice: const DecimalConverter().fromJson(json['finalPrice'] as num),
  paymentDto: PaymentDto.fromJson(json['paymentDto'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => Order2ItemDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  km: (json['km'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$OrderDetailResponseToJson(
  _OrderDetailResponse instance,
) => <String, dynamic>{
  'orderId': instance.orderId,
  'userId': instance.userId,
  'branchId': instance.branchId,
  'priceBeforeDiscount': const DecimalConverter().toJson(
    instance.priceBeforeDiscount,
  ),
  'totalItemCount': instance.totalItemCount,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'address': instance.address,
  'longitude': instance.longitude,
  'latitude': instance.latitude,
  'createdAt': const UtcDateTimeConverter().toJson(instance.createdAt),
  'contactPhone': instance.contactPhone,
  'contactName': instance.contactName,
  'deliveryFee': const DecimalConverter().toJson(instance.deliveryFee),
  'deliveryDiscount': const DecimalConverter().toJson(
    instance.deliveryDiscount,
  ),
  'orderDiscount': const DecimalConverter().toJson(instance.orderDiscount),
  'userOrderVoucher': instance.userOrderVoucher,
  'deliveryVoucher': instance.deliveryVoucher,
  'finalPrice': const DecimalConverter().toJson(instance.finalPrice),
  'paymentDto': instance.paymentDto,
  'items': instance.items,
  'km': instance.km,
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
