import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_state.freezed.dart';

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    @Default(false) bool isSending,
    @Default(false) bool isResetting,

    /// The address the code was emailed to; null while asking for it.
    String? sentTo,
    Object? error,
  }) = _ForgotPasswordState;
}
