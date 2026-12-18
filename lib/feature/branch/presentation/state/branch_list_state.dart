import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';

part 'branch_list_state.freezed.dart';

part 'branch_list_state.g.dart';

enum BranchListLoadStatus { initial, loading, success, failure }

@freezed
abstract class BranchListState with _$BranchListState {
  const factory BranchListState({
    @Default(BranchListLoadStatus.initial) BranchListLoadStatus status,
    @Default([]) List<BranchInfoResponse> branches,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalItems,
    @Default(1) int totalPage,
    BranchStatus? searchStatus,
    String? errorMessage,
  }) = _BranchListState;

  factory BranchListState.fromJson(Map<String, dynamic> json) =>
      _$BranchListStateFromJson(json);
}
