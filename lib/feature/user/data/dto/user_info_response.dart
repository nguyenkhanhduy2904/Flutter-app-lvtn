import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/address_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';

part 'user_info_response.freezed.dart';

part 'user_info_response.g.dart';

@freezed
abstract class UserInfoResponse with _$UserInfoResponse {
  const factory UserInfoResponse({
    required String id,
    required String displayName,
    required String role,
    required String status,
    String? phone,
    GenderEnum? gender,
    String? avatarUrl,
    @Default([]) List<AddressResponse> addresses,
    required bool isVerify
  }) = _UserInfoResponse;

 
  factory UserInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$UserInfoResponseFromJson(json);
}
