// NON-UI CHANGE: state of the searchable branch dropdown
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';

part 'branch_select_state.freezed.dart';

@freezed
abstract class BranchSelectState with _$BranchSelectState {
  const BranchSelectState._();

  const factory BranchSelectState({
    @Default(BranchListLoadStatus.initial) BranchListLoadStatus status,
    // separate from status, so loading more doesn't hide the current list
    @Default(BranchListLoadStatus.initial) BranchListLoadStatus loadMoreStatus,
    @Default([]) List<BranchInfoResponse> branches,
    @Default(1) int page,
    @Default(1) int totalPage,
    String? search,
  }) = _BranchSelectState;

  bool get hasMore => page < totalPage;
}
