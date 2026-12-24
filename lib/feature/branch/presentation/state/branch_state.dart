import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';

part 'branch_state.freezed.dart';

enum BranchSubmitStatus { idle, submitting, success, failure }

@freezed
abstract class BranchState with _$BranchState {
  const factory BranchState({
    @Default(BranchSubmitStatus.idle) BranchSubmitStatus status,
    String? errorMessage,
    BranchInfoResponse? response,
  }) = _BranchState;
}
