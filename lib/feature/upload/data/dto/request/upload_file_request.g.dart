// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_file_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadFileRequest _$UploadFileRequestFromJson(Map<String, dynamic> json) =>
    _UploadFileRequest(
      clientId: json['clientId'] as String,
      fileName: json['fileName'] as String,
      contentType: json['contentType'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
    );

Map<String, dynamic> _$UploadFileRequestToJson(_UploadFileRequest instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'fileName': instance.fileName,
      'contentType': instance.contentType,
      'fileSize': instance.fileSize,
    };
