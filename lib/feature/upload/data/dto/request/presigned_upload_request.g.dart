// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PresignedUploadRequest _$PresignedUploadRequestFromJson(
  Map<String, dynamic> json,
) => _PresignedUploadRequest(
  files: (json['files'] as List<dynamic>)
      .map((e) => UploadFileRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PresignedUploadRequestToJson(
  _PresignedUploadRequest instance,
) => <String, dynamic>{'files': instance.files};
