// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_voucher_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClaimVoucherState _$ClaimVoucherStateFromJson(
  Map<String, dynamic> json,
) => _ClaimVoucherState(
  claimStatus:
      $enumDecodeNullable(_$ClaimVoucherStatusEnumMap, json['claimStatus']) ??
      ClaimVoucherStatus.idle,
  errorMessage: json['errorMessage'] as String?,
  response: json['response'] == null
      ? null
      : ClaimVoucherResponse.fromJson(json['response'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ClaimVoucherStateToJson(_ClaimVoucherState instance) =>
    <String, dynamic>{
      'claimStatus': _$ClaimVoucherStatusEnumMap[instance.claimStatus]!,
      'errorMessage': instance.errorMessage,
      'response': instance.response,
    };

const _$ClaimVoucherStatusEnumMap = {
  ClaimVoucherStatus.idle: 'idle',
  ClaimVoucherStatus.submitting: 'submitting',
  ClaimVoucherStatus.failure: 'failure',
  ClaimVoucherStatus.success: 'success',
};
