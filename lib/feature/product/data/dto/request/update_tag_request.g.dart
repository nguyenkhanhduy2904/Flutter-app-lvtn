// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_tag_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateTagRequest _$UpdateTagRequestFromJson(Map<String, dynamic> json) =>
    _UpdateTagRequest(
      name: json['name'] as String?,
      status: $enumDecodeNullable(_$TagStatusEnumMap, json['status']),
    );

Map<String, dynamic> _$UpdateTagRequestToJson(_UpdateTagRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'status': _$TagStatusEnumMap[instance.status],
    };

const _$TagStatusEnumMap = {
  TagStatus.ACTIVE: 'ACTIVE',
  TagStatus.INACTIVE: 'INACTIVE',
};
