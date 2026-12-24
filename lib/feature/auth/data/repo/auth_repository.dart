import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/core/network/plain_dio_provider.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/api/auth_api.dart';

import 'package:restaurant_app_fe/feature/auth/data/dto/request/forgot_password_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/login_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/refresh_token_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/register_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    AuthApi(ref.watch(plainDioProvider)),
    ref.watch(tokenStorageProvider),
  );
});

// For creating staff accounts, which needs the signed-in admin's token.
// Separate from authRepositoryProvider because the interceptor depends on that
// one to refresh tokens.
final staffAccountRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    AuthApi(ref.watch(interceptorDioProvider)),
    ref.watch(tokenStorageProvider),
  );
});

class AuthRepository {
  AuthRepository(this._authApi, this._tokenStorage);

  final AuthApi _authApi;
  final TokenStorage _tokenStorage;

  Future<ApiResponse<AuthResponse>> register({
    required String email,
    required String password,
    required String displayName,
    String? phone,
    String? gender,
  }) async {
    final request = RegisterRequest(
      email: email,
      password: password,
      displayName: displayName,
      phone: phone,
      gender: gender,
    );
    try {
      return await _authApi.register(request);
    } on DioException catch (e) {
      print('Request data: ${e.requestOptions.data}');
      print('Status code: ${e.response?.statusCode}');
      print('Backend response: ${e.response?.data}');
      rethrow;
    }
  }

  Future<ApiResponse<AuthResponse>> refreshAndSaveToken() async {
    final refreshToken = await _tokenStorage.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      //TODO:
      throw StateError("Refresh token not found");
    }

    final response = await _authApi.refresh(
      RefreshTokenRequest(refreshToken: refreshToken),
    );

    if (!response.success) {
      return response;
    }
    final data = response.data;
    await _tokenStorage.saveRefreshToken(data!.refreshToken);
    await _tokenStorage.saveAccessToken(data.accessToken);
    return response;
  }

  Future<ApiResponse<AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    final request = LoginRequest(email: email, password: password);
    try {
      return await _authApi.login(request);
    } on DioException catch (e) {
      print('Request data: ${e.requestOptions.data}');
      print('Status code: ${e.response?.statusCode}');
      print('Backend response: ${e.response?.data}');
      rethrow;
    }
  }

  Future<ApiResponse<String>> requestForgotPassword(String email) {
    return _authApi.requestForgotPassword(email);
  }

  Future<ApiResponse<String>> confirmForgotPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) {
    return _authApi.confirmForgotPassword(
      ForgotPasswordRequest(
        email: email,
        newPass: newPassword,
        verifyRequest: ForgotPasswordCode(otp: otp),
      ),
    );
  }

  Future<ApiResponse<UserInfoResponse>> registerStaff(
    String branchId,
    RegisterRequest request,
  ) {
    return _authApi.registerStaff(branchId, request);
  }
}
