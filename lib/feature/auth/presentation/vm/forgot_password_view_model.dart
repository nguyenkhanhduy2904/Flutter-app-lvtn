import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/forgot_password_state.dart';
import 'package:restaurant_app_fe/share/api_error_message.dart';

final forgotPasswordViewModelProvider =
    NotifierProvider.autoDispose<ForgotPasswordViewModel, ForgotPasswordState>(
      ForgotPasswordViewModel.new,
    );

class ForgotPasswordViewModel extends Notifier<ForgotPasswordState> {
  @override
  ForgotPasswordState build() => const ForgotPasswordState();

  Future<bool> sendCode(String email) async {
    if (state.isSending) return false;
    state = state.copyWith(isSending: true, error: null);

    try {
      final response = await ref
          .read(authRepositoryProvider)
          .requestForgotPassword(email);
      if (!ref.mounted) return false;

      state = state.copyWith(
        isSending: false,
        sentTo: response.success ? email : state.sentTo,
        error: response.success ? null : response.message,
      );
      return response.success;
    } catch (error) {
      debugPrint('Send reset code failed: $error');
      if (!ref.mounted) return false;

      state = state.copyWith(isSending: false, error: apiErrorMessage(error));
      return false;
    }
  }

  Future<bool> resetPassword({
    required String otp,
    required String newPassword,
  }) async {
    final email = state.sentTo;
    if (email == null || state.isResetting) return false;
    state = state.copyWith(isResetting: true, error: null);

    try {
      final response = await ref
          .read(authRepositoryProvider)
          .confirmForgotPassword(
            email: email,
            otp: otp,
            newPassword: newPassword,
          );
      if (!ref.mounted) return response.success;

      state = state.copyWith(
        isResetting: false,
        error: response.success ? null : response.message,
      );
      return response.success;
    } catch (error) {
      debugPrint('Reset password failed: $error');
      if (!ref.mounted) return false;

      state = state.copyWith(isResetting: false, error: apiErrorMessage(error));
      return false;
    }
  }

  void changeEmail() => state = const ForgotPasswordState();
}
