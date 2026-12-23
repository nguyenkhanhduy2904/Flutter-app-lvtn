// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ForgotPasswordRequest _$ForgotPasswordRequestFromJson(
  Map<String, dynamic> json,
) => _ForgotPasswordRequest(
  email: json['email'] as String,
  newPass: json['newPass'] as String,
  verifyRequest: ForgotPasswordCode.fromJson(
    json['verifyRequest'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ForgotPasswordRequestToJson(
  _ForgotPasswordRequest instance,
) => <String, dynamic>{
  'email': instance.email,
  'newPass': instance.newPass,
  'verifyRequest': instance.verifyRequest,
};

_ForgotPasswordCode _$ForgotPasswordCodeFromJson(Map<String, dynamic> json) =>
    _ForgotPasswordCode(
      otp: json['otp'] as String,
      purpose: json['purpose'] as String? ?? 'FORGOT_PASSWORD',
    );

Map<String, dynamic> _$ForgotPasswordCodeToJson(_ForgotPasswordCode instance) =>
    <String, dynamic>{'otp': instance.otp, 'purpose': instance.purpose};
