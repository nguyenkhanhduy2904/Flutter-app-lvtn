import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/change_password_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/verify_email_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/avatar_change_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/address_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/avatar_change_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/update_profile_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/retrofit.dart';

part 'user_api.g.dart';

@RestApi()
abstract class UserApi {
  factory UserApi(Dio dio, {String baseUrl}) = _UserApi;

  @GET("/auth/verify-email")
  Future<ApiResponse<String>> requestEmailVerification();

  @POST("/auth/verify-email")
  Future<ApiResponse<UserInfoResponse>> verifyEmail(
    @Body() VerifyEmailRequest request,
  );

  @POST("/auth/change-pass")
  Future<ApiResponse<String>> changePassword(
    @Body() ChangePasswordRequest request,
  );

  @GET("/user/me")
  Future<ApiResponse<UserInfoResponse>> getMe();

  @PATCH("/user/me")
  Future<ApiResponse<UserInfoResponse>> editProfile(
    @Body() UpdateProfileRequest request,
  );

  @PATCH("/user/change-avatar")
  Future<ApiResponse<AvatarChangeResponse>> changeAvatar(
    @Body() AvatarChangeRequest request,
  );

  @GET("/user/staff")
  Future<ApiResponse<PageResponse<StaffInfo>>> getStaff(
    // NON-UI CHANGE: was @QUERY, which never sent status
    @Query("status") String? status,
    // NON-UI CHANGE: new staff list filters
    @Query("branchId") String? branchId,
    @Query("name") String? name,
    @Query("page") int page,
    @Query("size") int size,
  );

  @PATCH("/user/staff/{id}")
  Future<ApiResponse<StaffInfo>> updateStaff(
    @Path("id") String id,
    @Query("status") String? status,
    @Query("branchId") String? branchId,
  );

  @GET("/user/staff/me")
  Future<ApiResponse<StaffInfo>> getMyStaffInfo();

  @POST("/user/add-address")
  Future<ApiResponse<UserInfoResponse>> addAddress(
    @Body() AddressRequest request,
  );

  @PATCH("/user/{addressId}/remove-address")
  Future<ApiResponse<UserInfoResponse>> removeAddress(
    @Path("addressId") String addressId,
  );

  @PATCH("/user/{addressId}/set-default")
  Future<ApiResponse<UserInfoResponse>> setDefaultAddress(
    @Path("addressId") String addressId,
  );
}
