// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterState _$RegisterStateFromJson(Map<String, dynamic> json) =>
    _RegisterState(
      isLoading: json['isLoading'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
      response: json['response'] == null
          ? null
          : AuthResponse.fromJson(json['response'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegisterStateToJson(_RegisterState instance) =>
    <String, dynamic>{
      'isLoading': instance.isLoading,
      'errorMessage': instance.errorMessage,
      'response': instance.response,
    };
