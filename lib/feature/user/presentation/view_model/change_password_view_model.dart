import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/change_password_state.dart';
import 'package:restaurant_app_fe/share/api_error_message.dart';

final changePasswordViewModelProvider =
    NotifierProvider.autoDispose<ChangePasswordViewModel, ChangePasswordState>(
      ChangePasswordViewModel.new,
    );

class ChangePasswordViewModel extends Notifier<ChangePasswordState> {
  @override
  ChangePasswordState build() => const ChangePasswordState();

  Future<bool> changePassword({
    required String oldPass,
    required String newPass,
  }) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, error: null);

    try {
      final response = await ref
          .read(userRepositoryProvider)
          .changePassword(oldPass: oldPass, newPass: newPass);
      if (!ref.mounted) return response.success;

      state = state.copyWith(
        isSubmitting: false,
        error: response.success ? null : response.message,
      );
      return response.success;
    } catch (error) {
      // The request holds passwords, so only the server message is kept.
      debugPrint('Change password failed');
      if (!ref.mounted) return false;

      state = state.copyWith(
        isSubmitting: false,
        error: apiErrorMessage(error),
      );
      return false;
    }
  }
}
