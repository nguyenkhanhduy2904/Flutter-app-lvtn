// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_upload_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompleteUploadItem _$CompleteUploadItemFromJson(Map<String, dynamic> json) =>
    _CompleteUploadItem(
      uploadId: json['uploadId'] as String,
      status: $enumDecode(_$UploadStatusEnumMap, json['status']),
      message: json['message'] as String,
    );

Map<String, dynamic> _$CompleteUploadItemToJson(_CompleteUploadItem instance) =>
    <String, dynamic>{
      'uploadId': instance.uploadId,
      'status': _$UploadStatusEnumMap[instance.status]!,
      'message': instance.message,
    };

const _$UploadStatusEnumMap = {
  UploadStatus.PENDING: 'PENDING',
  UploadStatus.UPLOADED: 'UPLOADED',
  UploadStatus.ATTACHED: 'ATTACHED',
  UploadStatus.EXPIRED: 'EXPIRED',
  UploadStatus.FAILED: 'FAILED',
};
