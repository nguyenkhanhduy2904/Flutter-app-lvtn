// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TagResponse _$TagResponseFromJson(Map<String, dynamic> json) => _TagResponse(
  id: json['id'] as String,
  name: json['name'] as String,
  status: $enumDecode(_$TagStatusEnumMap, json['status']),
);

Map<String, dynamic> _$TagResponseToJson(_TagResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': _$TagStatusEnumMap[instance.status]!,
    };

const _$TagStatusEnumMap = {
  TagStatus.ACTIVE: 'ACTIVE',
  TagStatus.INACTIVE: 'INACTIVE',
};
