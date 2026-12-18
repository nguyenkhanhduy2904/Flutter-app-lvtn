// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_list_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BranchListState _$BranchListStateFromJson(Map<String, dynamic> json) =>
    _BranchListState(
      status:
          $enumDecodeNullable(_$BranchListLoadStatusEnumMap, json['status']) ??
          BranchListLoadStatus.initial,
      branches:
          (json['branches'] as List<dynamic>?)
              ?.map(
                (e) => BranchInfoResponse.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      totalPage: (json['totalPage'] as num?)?.toInt() ?? 1,
      searchStatus: $enumDecodeNullable(
        _$BranchStatusEnumMap,
        json['searchStatus'],
      ),
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$BranchListStateToJson(_BranchListState instance) =>
    <String, dynamic>{
      'status': _$BranchListLoadStatusEnumMap[instance.status]!,
      'branches': instance.branches,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'totalItems': instance.totalItems,
      'totalPage': instance.totalPage,
      'searchStatus': _$BranchStatusEnumMap[instance.searchStatus],
      'errorMessage': instance.errorMessage,
    };

const _$BranchListLoadStatusEnumMap = {
  BranchListLoadStatus.initial: 'initial',
  BranchListLoadStatus.loading: 'loading',
  BranchListLoadStatus.success: 'success',
  BranchListLoadStatus.failure: 'failure',
};

const _$BranchStatusEnumMap = {
  BranchStatus.ACTIVE: 'ACTIVE',
  BranchStatus.INACTIVE: 'INACTIVE',
};
