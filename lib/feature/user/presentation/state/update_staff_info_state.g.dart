// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_staff_info_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateStaffInfoState _$UpdateStaffInfoStateFromJson(
  Map<String, dynamic> json,
) => _UpdateStaffInfoState(
  updateStatus:
      $enumDecodeNullable(
        _$UpdateStaffInfoStatusEnumMap,
        json['updateStatus'],
      ) ??
      UpdateStaffInfoStatus.idle,
  branchListLoadStatus:
      $enumDecodeNullable(
        _$BranchListLoadStatusEnumMap,
        json['branchListLoadStatus'],
      ) ??
      BranchListLoadStatus.initial,
  branches:
      (json['branches'] as List<dynamic>?)
          ?.map((e) => BranchInfoResponse.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  errorMessage: json['errorMessage'] as String?,
  response: json['response'] == null
      ? null
      : StaffInfo.fromJson(json['response'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UpdateStaffInfoStateToJson(
  _UpdateStaffInfoState instance,
) => <String, dynamic>{
  'updateStatus': _$UpdateStaffInfoStatusEnumMap[instance.updateStatus]!,
  'branchListLoadStatus':
      _$BranchListLoadStatusEnumMap[instance.branchListLoadStatus]!,
  'branches': instance.branches,
  'errorMessage': instance.errorMessage,
  'response': instance.response,
};

const _$UpdateStaffInfoStatusEnumMap = {
  UpdateStaffInfoStatus.idle: 'idle',
  UpdateStaffInfoStatus.submitting: 'submitting',
  UpdateStaffInfoStatus.failure: 'failure',
  UpdateStaffInfoStatus.success: 'success',
};

const _$BranchListLoadStatusEnumMap = {
  BranchListLoadStatus.initial: 'initial',
  BranchListLoadStatus.loading: 'loading',
  BranchListLoadStatus.success: 'success',
  BranchListLoadStatus.failure: 'failure',
};
