// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TagListRequest _$TagListRequestFromJson(Map<String, dynamic> json) =>
    _TagListRequest(
      tagIds:
          (json['tagIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TagListRequestToJson(_TagListRequest instance) =>
    <String, dynamic>{'tagIds': instance.tagIds};
