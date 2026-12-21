// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddressRequest _$AddressRequestFromJson(Map<String, dynamic> json) =>
    _AddressRequest(
      address: json['address'] as String,
      longitude: (json['longitude'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
      name: json['name'] as String,
      isDefault: json['isDefault'] as bool?,
    );

Map<String, dynamic> _$AddressRequestToJson(_AddressRequest instance) =>
    <String, dynamic>{
      'address': instance.address,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'name': instance.name,
      'isDefault': instance.isDefault,
    };
