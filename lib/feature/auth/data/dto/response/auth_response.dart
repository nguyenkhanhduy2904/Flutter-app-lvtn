import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

part 'auth_response.freezed.dart';

part 'auth_response.g.dart';

@freezed
abstract class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required String accessToken,
    required String refreshToken,
    required UserInfoResponse userInfoResponse,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
