import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';

part 'login_state.freezed.dart';

part 'login_state.g.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default(false) bool isLoading,
    Object? errorMessage,
    // AuthResponse? response,
  }) = _LoginState;

  factory LoginState.fromJson(Map<String, dynamic> json) =>
      _$LoginStateFromJson(json);
}
