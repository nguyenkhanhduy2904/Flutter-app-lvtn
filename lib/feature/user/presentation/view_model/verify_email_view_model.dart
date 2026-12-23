import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/verify_email_state.dart';
import 'package:restaurant_app_fe/share/api_error_message.dart';

final verifyEmailViewModelProvider =
    NotifierProvider.autoDispose<VerifyEmailViewModel, VerifyEmailState>(
      VerifyEmailViewModel.new,
    );

class VerifyEmailViewModel extends Notifier<VerifyEmailState> {
  @override
  VerifyEmailState build() => const VerifyEmailState();

  Future<bool> sendCode() async {
    if (state.isSending) return false;
    state = state.copyWith(isSending: true, error: null);

    try {
      final response = await ref
          .read(userRepositoryProvider)
          .requestEmailVerification();
      if (!ref.mounted) return false;

      state = state.copyWith(
        isSending: false,
        codeSent: state.codeSent || response.success,
        error: response.success ? null : response.message,
      );
      return response.success;
    } catch (error) {
      debugPrint('Send verification code failed: $error');
      if (!ref.mounted) return false;

      state = state.copyWith(isSending: false, error: apiErrorMessage(error));
      return false;
    }
  }

  Future<bool> verify(String otp) async {
    if (state.isVerifying) return false;
    state = state.copyWith(isVerifying: true, error: null);

    // Read before the await: this provider may be disposed by then.
    final auth = ref.read(authViewModelProvider.notifier);

    try {
      final response = await ref.read(userRepositoryProvider).verifyEmail(otp);
      final user = response.data;
      final verified = response.success && user != null;
      if (verified) auth.updateUser(user);
      if (!ref.mounted) return verified;

      state = state.copyWith(
        isVerifying: false,
        error: verified ? null : response.message,
      );
      return verified;
    } catch (error) {
      debugPrint('Verify email failed: $error');
      if (!ref.mounted) return false;

      state = state.copyWith(isVerifying: false, error: apiErrorMessage(error));
      return false;
    }
  }
}
