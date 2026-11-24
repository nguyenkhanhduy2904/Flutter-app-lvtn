// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PresignedUploadResponse _$PresignedUploadResponseFromJson(
  Map<String, dynamic> json,
) => _PresignedUploadResponse(
  uploads: (json['uploads'] as List<dynamic>)
      .map((e) => PresignedUploadItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PresignedUploadResponseToJson(
  _PresignedUploadResponse instance,
) => <String, dynamic>{'uploads': instance.uploads};
