import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

part 'staff_info.freezed.dart';
part 'staff_info.g.dart';

@freezed
abstract class StaffInfo with _$StaffInfo {
  const factory StaffInfo({
    required UserInfoResponse info,
    required BranchInfoResponse branch
    
  }) = _StaffInfo;

  factory StaffInfo.fromJson(Map<String, dynamic> json) =>
      _$StaffInfoFromJson(json);
}