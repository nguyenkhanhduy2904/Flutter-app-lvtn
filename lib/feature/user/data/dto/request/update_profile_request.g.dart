// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProfileRequest _$UpdateProfileRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProfileRequest(
  displayName: json['displayName'] as String?,
  phone: json['phone'] as String?,
  gender: $enumDecodeNullable(_$GenderEnumEnumMap, json['gender']),
  avatarUploadId: json['avatarUploadId'] as String?,
);

Map<String, dynamic> _$UpdateProfileRequestToJson(
  _UpdateProfileRequest instance,
) => <String, dynamic>{
  'displayName': instance.displayName,
  'phone': instance.phone,
  'gender': _$GenderEnumEnumMap[instance.gender],
  'avatarUploadId': instance.avatarUploadId,
};

const _$GenderEnumEnumMap = {
  GenderEnum.MALE: 'MALE',
  GenderEnum.FEMALE: 'FEMALE',
  GenderEnum.OTHERS: 'OTHERS',
};
