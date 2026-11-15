// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BranchInfoResponse _$BranchInfoResponseFromJson(Map<String, dynamic> json) =>
    _BranchInfoResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      longitude: (json['longitude'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
      status: $enumDecode(_$BranchStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$BranchInfoResponseToJson(_BranchInfoResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'status': _$BranchStatusEnumMap[instance.status]!,
    };

const _$BranchStatusEnumMap = {
  BranchStatus.ACTIVE: 'ACTIVE',
  BranchStatus.INACTIVE: 'INACTIVE',
};
