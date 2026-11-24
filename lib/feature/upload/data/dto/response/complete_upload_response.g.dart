// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'complete_upload_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompleteUploadResponse _$CompleteUploadResponseFromJson(
  Map<String, dynamic> json,
) => _CompleteUploadResponse(
  uploads: (json['uploads'] as List<dynamic>)
      .map((e) => CompleteUploadItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CompleteUploadResponseToJson(
  _CompleteUploadResponse instance,
) => <String, dynamic>{'uploads': instance.uploads};
