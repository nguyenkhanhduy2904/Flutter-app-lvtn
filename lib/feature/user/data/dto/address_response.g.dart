// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddressResponse _$AddressResponseFromJson(Map<String, dynamic> json) =>
    _AddressResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      isDefault: json['isDefault'] as bool,
      longitude: const DecimalConverter().fromJson(json['longitude'] as num),
      latitude: const DecimalConverter().fromJson(json['latitude'] as num),
    );

Map<String, dynamic> _$AddressResponseToJson(_AddressResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'isDefault': instance.isDefault,
      'longitude': const DecimalConverter().toJson(instance.longitude),
      'latitude': const DecimalConverter().toJson(instance.latitude),
    };
