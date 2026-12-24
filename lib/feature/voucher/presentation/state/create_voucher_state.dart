import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/create_voucher_response.dart';

part 'create_voucher_state.freezed.dart';

enum CreateVoucherStatus { idle, submitting, success, failure }

@freezed
abstract class CreateVoucherState with _$CreateVoucherState {
  const factory CreateVoucherState({
    @Default(CreateVoucherStatus.idle) CreateVoucherStatus createStatus,
    Object? errorMessage,
    CreateVoucherResponse? response,
    @Default([]) List<BranchInfoResponse> branches,
    @Default(BranchListLoadStatus.initial) BranchListLoadStatus branchesStatus,
  }) = _CreateVoucherState;
}
