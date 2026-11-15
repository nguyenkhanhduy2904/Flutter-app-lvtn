import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';

part 'branch_state.freezed.dart';

enum BranchSubmitStatus { idle, submitting, success, failure }

enum BranchLoadDataStatus { initial, loading, success, failure }

@freezed
abstract class BranchState with _$BranchState {
  const factory BranchState({
    @Default(BranchSubmitStatus.idle) BranchSubmitStatus status,
    @Default(BranchLoadDataStatus.initial)BranchLoadDataStatus loadStatus,
    String? errorMessage,
    BranchInfoResponse? response,

    @Default([]) List<ProductSummaryResponse> products,
  }) = _BranchState;
}
