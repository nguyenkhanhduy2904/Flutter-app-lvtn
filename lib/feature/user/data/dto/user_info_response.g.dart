// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserInfoResponse _$UserInfoResponseFromJson(Map<String, dynamic> json) =>
    _UserInfoResponse(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      role: json['role'] as String,
      status: json['status'] as String,
      phone: json['phone'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumEnumMap, json['gender']),
      avatarUrl: json['avatarUrl'] as String?,
      addresses:
          (json['addresses'] as List<dynamic>?)
              ?.map((e) => AddressResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isVerify: json['isVerify'] as bool,
    );

Map<String, dynamic> _$UserInfoResponseToJson(_UserInfoResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'role': instance.role,
      'status': instance.status,
      'phone': instance.phone,
      'gender': _$GenderEnumEnumMap[instance.gender],
      'avatarUrl': instance.avatarUrl,
      'addresses': instance.addresses,
      'isVerify': instance.isVerify,
    };

const _$GenderEnumEnumMap = {
  GenderEnum.MALE: 'MALE',
  GenderEnum.FEMALE: 'FEMALE',
  GenderEnum.OTHERS: 'OTHERS',
};
