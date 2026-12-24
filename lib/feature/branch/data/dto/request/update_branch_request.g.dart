// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_branch_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateBranchRequest _$UpdateBranchRequestFromJson(Map<String, dynamic> json) =>
    _UpdateBranchRequest(
      name: json['name'] as String?,
      address: json['address'] as String?,
      longitude: (json['longitude'] as num?)?.toDouble(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      status: $enumDecodeNullable(_$BranchStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$UpdateBranchRequestToJson(
  _UpdateBranchRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'address': instance.address,
  'longitude': instance.longitude,
  'latitude': instance.latitude,
  'status': _$BranchStatusEnumMap[instance.status],
};

const _$BranchStatusEnumMap = {
  BranchStatus.ACTIVE: 'ACTIVE',
  BranchStatus.INACTIVE: 'INACTIVE',
};
