import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/avatar_change_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/avatar_change_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/update_profile_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:retrofit/retrofit.dart';

part 'user_api.g.dart';

@RestApi()
abstract class UserApi {
  factory UserApi(Dio dio, {String baseUrl}) = _UserApi;

  @GET("/user/me")
  Future<ApiResponse<UserInfoResponse>> getMe ();

  @PATCH("/user/me")
  Future<ApiResponse<UserInfoResponse>> editProfile(@Body() UpdateProfileRequest request );

  @PATCH("/user/change-avatar")
  Future<ApiResponse<AvatarChangeResponse>> changeAvatar(@Body() AvatarChangeRequest request);

  

}