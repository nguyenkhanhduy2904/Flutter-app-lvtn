import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';

part 'update_staff_info_state.freezed.dart';
part 'update_staff_info_state.g.dart';

enum UpdateStaffInfoStatus { idle, submitting, failure, success }

@freezed
abstract class UpdateStaffInfoState with _$UpdateStaffInfoState {
  const factory UpdateStaffInfoState({
    @Default(UpdateStaffInfoStatus.idle) UpdateStaffInfoStatus updateStatus,
    @Default(BranchListLoadStatus.initial)
    BranchListLoadStatus branchListLoadStatus,
    @Default([]) List<BranchInfoResponse> branches,
    Object? errorMessage,
    StaffInfo? response,
  }) = _UpdateStaffInfoState;

  factory UpdateStaffInfoState.fromJson(Map<String, dynamic> json) =>
      _$UpdateStaffInfoStateFromJson(json);
}
