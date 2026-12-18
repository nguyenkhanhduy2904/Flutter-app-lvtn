// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_preview_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderPreviewRequest _$OrderPreviewRequestFromJson(Map<String, dynamic> json) =>
    _OrderPreviewRequest(
      branchId: json['branchId'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      contactName: json['contactName'] as String?,
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      userOrderVoucherId: json['userOrderVoucherId'] as String?,
      userDeliveryVoucherId: json['userDeliveryVoucherId'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItemRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderPreviewRequestToJson(
  _OrderPreviewRequest instance,
) => <String, dynamic>{
  'branchId': instance.branchId,
  'address': instance.address,
  'phone': instance.phone,
  'contactName': instance.contactName,
  'longitude': instance.longitude,
  'latitude': instance.latitude,
  'userOrderVoucherId': instance.userOrderVoucherId,
  'userDeliveryVoucherId': instance.userDeliveryVoucherId,
  'items': instance.items,
};
