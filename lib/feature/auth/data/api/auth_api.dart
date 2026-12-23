import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/forgot_password_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/login_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/refresh_token_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/register_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/response/auth_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('/auth/register')
  Future<ApiResponse<AuthResponse>> register(@Body() RegisterRequest request);

  @POST('/auth/refresh')
  Future<ApiResponse<AuthResponse>> refresh(
    @Body() RefreshTokenRequest request,
  );

  @GET('/auth/forgot-password')
  Future<ApiResponse<String>> requestForgotPassword(
    @Query('email') String email,
  );

  @POST('/auth/forgot-password')
  Future<ApiResponse<String>> confirmForgotPassword(
    @Body() ForgotPasswordRequest request,
  );

  @POST('/auth/login')
  Future<ApiResponse<AuthResponse>> login(@Body() LoginRequest request);

  @POST("/auth/{branchId}/register-staff")
  Future<ApiResponse<UserInfoResponse>> registerStaff(
    @Path("branchId") String branchId, // must match {branchId} exactly
    @Body() RegisterRequest request,
  );
}
