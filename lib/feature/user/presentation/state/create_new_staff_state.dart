import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';

part 'create_new_staff_state.freezed.dart';

enum CreateNewStaffStatus { idle, submitting, failure, success }

@freezed
abstract class CreateNewStaffState with _$CreateNewStaffState {
  const factory CreateNewStaffState({
    @Default(CreateNewStaffStatus.idle) CreateNewStaffStatus createStatus,
    @Default(BranchListLoadStatus.initial)
    BranchListLoadStatus branchListLoadStatus,
    @Default([]) List<BranchInfoResponse> branches,
    Object? errorMessage,
    UserInfoResponse? response,
  }) = _CreateNewStaffState;
}
