import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/login_state.dart';


final loginViewModelProvider = NotifierProvider<LoginViewModel, LoginState>(
  LoginViewModel.new
);



class LoginViewModel extends Notifier<LoginState> {
  @override
  LoginState build() {
    return const LoginState();
  }

  Future<void> login({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repo = ref.read(authRepositoryProvider);

      final response = await repo.login(email: email, password: password);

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
