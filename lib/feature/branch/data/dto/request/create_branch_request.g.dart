// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_branch_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateBranchRequest _$CreateBranchRequestFromJson(Map<String, dynamic> json) =>
    _CreateBranchRequest(
      name: json['name'] as String,
      address: json['address'] as String,
      longitude: (json['longitude'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
    );

Map<String, dynamic> _$CreateBranchRequestToJson(
  _CreateBranchRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'address': instance.address,
  'longitude': instance.longitude,
  'latitude': instance.latitude,
};
