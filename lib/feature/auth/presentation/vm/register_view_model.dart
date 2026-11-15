import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/register_state.dart';

final registerViewModelProvider =
    NotifierProvider<RegisterViewModel, RegisterState>(RegisterViewModel.new);

class RegisterViewModel extends Notifier<RegisterState> {
  @override
  RegisterState build() {
    return const RegisterState();
  }

  Future<void> register({
    required String email,
    required String password,
    required String displayName,
    String? phone,
    String? gender,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.register(
        email: email,
        password: password,
        displayName: displayName,
        phone: phone,
        gender: gender,
      );

      final tokenStorage = ref.read(tokenStorageProvider);
      await tokenStorage.saveAccessToken(response.data!.accessToken);
      await tokenStorage.saveRefreshToken(response.data!.refreshToken);

      state = state.copyWith(
        isLoading: false,
        errorMessage: null,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(isLoading: false, errorMessage: error.toString());

      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }


}
