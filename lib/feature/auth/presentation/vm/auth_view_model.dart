import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';

final authViewModelProvider = NotifierProvider<AuthViewModel, AuthState>(
  AuthViewModel.new,
);

final currentStaffInfoProvider = Provider<StaffInfo?>((ref) {
  return ref.watch(authViewModelProvider.select((s) => s.staffInfo));
});

final currentBranchIdProvider = Provider<String?>((ref) {
  return ref.watch(authViewModelProvider.select((s) => s.staffInfo?.branch.id));
});

class AuthViewModel extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState();
  }

  Future<StaffInfo?> _loadStaffInfo(UserInfoResponse user) async {
    if (user.role != 'STAFF') return null; // see the note on role below
    try {
      final res = await ref.read(userRepositoryProvider).getMyStaffInfo();
      return res.data;
    } catch (e) {
      debugPrint('Load staff info failed: $e');
      return null;
    }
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

    try {
      final me = await ref.read(userRepositoryProvider).getMe();

      if (me.success && me.data != null && me.data!.status == "ACTIVE") {
        final staffInfo = await _loadStaffInfo(me.data!);
        state = state.copyWith(
          authStatus: AuthStatus.authenticate,
          userInfo: me.data,
          staffInfo: staffInfo,
        );
      } else {
        state = state.copyWith(
          authStatus: AuthStatus.unauthenticate,
          userInfo: null,
          staffInfo: null,
        );
      }
    } on DioException catch (e) {
      debugPrint('Restore session failed: ${e.message}');

      // Consider attempting refresh-token recovery here.

      state = state.copyWith(
        authStatus: AuthStatus.unauthenticate,
        userInfo: null,
      );
    } catch (e, stackTrace) {
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');

      state = state.copyWith(
        authStatus: AuthStatus.unauthenticate,
        userInfo: null,
      );
    }
  }

  Future<void> onAuthenticated(AuthResponse authResponse) async {
    final storage = ref.read(tokenStorageProvider);
    await storage.saveAccessToken(authResponse.accessToken);
    await storage.saveRefreshToken(authResponse.refreshToken);

    final user = authResponse.userInfoResponse;
    final staffInfo = await _loadStaffInfo(user);

    state = state.copyWith(
      authStatus: AuthStatus.authenticate,
      userInfo: user,
      staffInfo: staffInfo,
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
