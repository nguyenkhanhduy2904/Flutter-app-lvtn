import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';

final authViewModelProvider = NotifierProvider<AuthViewModel, AuthState>(
  AuthViewModel.new,
);

class AuthViewModel extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState();
  }

  Future<void> restoreSession() async {
    final storage = ref.read(tokenStorageProvider);
    final token = await storage.readAccessToken();
    if (!storage.isAccessTokenValid(token)) {
      state = state.copyWith(
        authStatus: AuthStatus.unauthenticate,
        userInfo: null,
      );
      return;
    }

    debugPrint("Token: ${token}");

    try {
      final me = await ref.read(userRepositoryProvider).getMe();

      if (me.success) {
        state = state.copyWith(
          authStatus: AuthStatus.authenticate,
          userInfo: me.data,
        );
      }
    } on DioException catch (e) {
      debugPrint('URL: ${e.requestOptions.uri}');
      debugPrint('Auth header: ${e.requestOptions.headers['Authorization']}');
      debugPrint('Body: ${e.response?.data}');
    } catch (error, stackTrace) {
      state = state.copyWith(
        authStatus: AuthStatus.unauthenticate,
        userInfo: null,
      );
      debugPrint("Error: ${error.toString()}");
      debugPrint("StackTrace: ${stackTrace.toString()}");
    }
  }

  Future<void> onAuthenticated(AuthResponse authResponse) async {
    final storage = ref.read(tokenStorageProvider);
    await storage.saveAccessToken(authResponse.accessToken);
    await storage.saveRefreshToken(authResponse.refreshToken);

    state = state.copyWith(
      authStatus: AuthStatus.authenticate,
      userInfo: authResponse.userInfoResponse,
    );
  }

  void updateUser(UserInfoResponse userInfo) => state = state.copyWith(
    authStatus: AuthStatus.authenticate,
    userInfo: userInfo,
  );

  void updateAvatar(String avatarUrl) {
    final currentUser = state.userInfo;

    if (currentUser == null) return;

    state = state.copyWith(
      userInfo: currentUser.copyWith(avatarUrl: avatarUrl),
    );
  }

  Future<void> logout() async {
    await ref.read(tokenStorageProvider).clearTokens();
    state = state.copyWith(
      authStatus: AuthStatus.unauthenticate,
      userInfo: null,
    );
  }
}
