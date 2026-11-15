import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_info_response.freezed.dart';

part 'user_info_response.g.dart';

@freezed
abstract class UserInfoResponse with _$UserInfoResponse {
  const factory UserInfoResponse({
    required String id,
    required String displayName,
    required String role,
    required String status,
    String? phone,
    String? gender,
  }) = _UserInfoResponse;

  factory UserInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$UserInfoResponseFromJson(json);
}
