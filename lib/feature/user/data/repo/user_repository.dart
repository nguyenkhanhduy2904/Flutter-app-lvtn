import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/user/data/api/user_api.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/avatar_change_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/avatar_change_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/update_profile_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(UserApi(ref.watch(interceptorDioProvider)));
});

class UserRepository {
  UserRepository(this._userApi);

  final UserApi _userApi;

  Future<ApiResponse<UserInfoResponse>> getMe() {
    return _userApi.getMe();
  }

  Future<ApiResponse<AvatarChangeResponse>> changeAvatar({required String uploadId}) {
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
}
