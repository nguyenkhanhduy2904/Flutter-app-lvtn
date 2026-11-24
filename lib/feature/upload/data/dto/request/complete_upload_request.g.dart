// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompleteUploadRequest _$CompleteUploadRequestFromJson(
  Map<String, dynamic> json,
) => _CompleteUploadRequest(
  uploadIds: (json['uploadIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$CompleteUploadRequestToJson(
  _CompleteUploadRequest instance,
) => <String, dynamic>{'uploadIds': instance.uploadIds};
