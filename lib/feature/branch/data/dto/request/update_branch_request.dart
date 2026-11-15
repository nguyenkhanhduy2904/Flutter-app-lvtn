import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_branch_request.freezed.dart';

part 'update_branch_request.g.dart';

enum BranchStatus { ACTIVE, INACTIVE }

@freezed
abstract class UpdateBranchRequest with _$UpdateBranchRequest {
  const factory UpdateBranchRequest({
    String? name,
    String? address,
    double? longitude,
    double? latitude,
    bool? haveEveryProduct,
    Set<String>? excludedProductIds,
    BranchStatus? status,
  }) = _UpdateBranchRequest;

  factory UpdateBranchRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateBranchRequestFromJson(json);
}
