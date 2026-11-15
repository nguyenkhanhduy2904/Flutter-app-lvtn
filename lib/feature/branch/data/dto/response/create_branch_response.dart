import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';

part 'create_branch_response.freezed.dart';

part 'create_branch_response.g.dart';

@freezed
abstract class CreateBranchResponse with _$CreateBranchResponse {
  const factory CreateBranchResponse({
    required BranchInfoResponse branchInfoResponse,
  }) = _CreateBranchResponse;

  factory CreateBranchResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateBranchResponseFromJson(json);
}
