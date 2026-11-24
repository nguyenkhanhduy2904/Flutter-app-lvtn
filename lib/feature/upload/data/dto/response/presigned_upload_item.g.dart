// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presigned_upload_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PresignedUploadItem _$PresignedUploadItemFromJson(Map<String, dynamic> json) =>
    _PresignedUploadItem(
      clientId: json['clientId'] as String,
      uploadId: json['uploadId'] as String,
      uploadUrl: json['uploadUrl'] as String,
      objectKey: json['objectKey'] as String,
      method: json['method'] as String,
      expiresAt: const UtcDateTimeConverter().fromJson(
        json['expiresAt'] as String,
      ),
    );

Map<String, dynamic> _$PresignedUploadItemToJson(
  _PresignedUploadItem instance,
) => <String, dynamic>{
  'clientId': instance.clientId,
  'uploadId': instance.uploadId,
  'uploadUrl': instance.uploadUrl,
  'objectKey': instance.objectKey,
  'method': instance.method,
  'expiresAt': const UtcDateTimeConverter().toJson(instance.expiresAt),
};
