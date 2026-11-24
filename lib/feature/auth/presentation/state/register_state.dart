import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';

part 'register_state.freezed.dart';
part 'register_state.g.dart';

@freezed
abstract class RegisterState with _$RegisterState {
  const factory RegisterState({
    @Default(false) bool isLoading,
    String? errorMessage,
    // AuthResponse? response,
  }) = _RegisterState;

  factory RegisterState.fromJson(Map<String, dynamic> json) =>
      _$RegisterStateFromJson(json);
}
