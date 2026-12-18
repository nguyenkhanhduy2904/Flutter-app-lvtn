// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffInfo _$StaffInfoFromJson(Map<String, dynamic> json) => _StaffInfo(
  info: UserInfoResponse.fromJson(json['info'] as Map<String, dynamic>),
  branch: BranchInfoResponse.fromJson(json['branch'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StaffInfoToJson(_StaffInfo instance) =>
    <String, dynamic>{'info': instance.info, 'branch': instance.branch};
