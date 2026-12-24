import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/change_password_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/verify_email_request.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/user/data/api/user_api.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/avatar_change_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/address_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/avatar_change_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/update_profile_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(UserApi(ref.watch(interceptorDioProvider)));
});

class UserRepository {
  UserRepository(this._userApi);

  final UserApi _userApi;

  Future<ApiResponse<String>> requestEmailVerification() {
    return _userApi.requestEmailVerification();
  }

  Future<ApiResponse<UserInfoResponse>> verifyEmail(String otp) {
    return _userApi.verifyEmail(VerifyEmailRequest(otp: otp));
  }

  Future<ApiResponse<String>> changePassword({
    required String oldPass,
    required String newPass,
  }) {
    return _userApi.changePassword(
      ChangePasswordRequest(oldPass: oldPass, newPass: newPass),
    );
  }

  Future<ApiResponse<UserInfoResponse>> getMe() {
    return _userApi.getMe();
  }

  Future<ApiResponse<AvatarChangeResponse>> changeAvatar({
    required String uploadId,
  }) {
    return _userApi.changeAvatar(AvatarChangeRequest(uploadId: uploadId));
  }

  Future<ApiResponse<UserInfoResponse>> editProfile(
    String? displayName,
    String? phone,
    GenderEnum? gender,
  ) {
    return _userApi.editProfile(
      UpdateProfileRequest(
        displayName: displayName,
        phone: phone,
        gender: gender,
      ),
    );
  }

  Future<ApiResponse<PageResponse<StaffInfo>>> getStaff(
    String? status,
    int page,
    int size, {
    // NON-UI CHANGE: optional staff list filters
    String? branchId,
    String? name,
  }) {
    return _userApi.getStaff(status, branchId, name, page, size);
  }

  Future<ApiResponse<StaffInfo>> updateStaff(
    String id, {
    String? status,
    String? branchId,
  }) {
    return _userApi.updateStaff(id, status, branchId);
  }

  Future<ApiResponse<StaffInfo>> getMyStaffInfo() {
    return _userApi.getMyStaffInfo();
  }

  Future<ApiResponse<UserInfoResponse>> addAddress(AddressRequest request) {
    return _userApi.addAddress(request);
  }

  Future<ApiResponse<UserInfoResponse>> removeAddress(String addressId) {
    return _userApi.removeAddress(addressId);
  }

  Future<ApiResponse<UserInfoResponse>> setDefaultAddress(String addressId) {
    return _userApi.setDefaultAddress(addressId);
  }
}
