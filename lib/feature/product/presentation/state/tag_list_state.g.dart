// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_list_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TagListState _$TagListStateFromJson(Map<String, dynamic> json) =>
    _TagListState(
      status:
          $enumDecodeNullable(_$TagListLoadStatusEnumMap, json['status']) ??
          TagListLoadStatus.initial,
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => TagResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      searchName: json['searchName'] as String?,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$TagListStateToJson(_TagListState instance) =>
    <String, dynamic>{
      'status': _$TagListLoadStatusEnumMap[instance.status]!,
      'tags': instance.tags,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'totalItems': instance.totalItems,
      'searchName': instance.searchName,
      'errorMessage': instance.errorMessage,
    };

const _$TagListLoadStatusEnumMap = {
  TagListLoadStatus.initial: 'initial',
  TagListLoadStatus.loading: 'loading',
  TagListLoadStatus.success: 'success',
  TagListLoadStatus.failure: 'failure',
};
