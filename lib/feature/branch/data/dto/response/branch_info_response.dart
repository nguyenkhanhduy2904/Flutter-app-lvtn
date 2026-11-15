import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';

part 'branch_info_response.freezed.dart';

part 'branch_info_response.g.dart';

@freezed
abstract class BranchInfoResponse with _$BranchInfoResponse {
  const factory BranchInfoResponse({
    required String id,
    required String name,
    required String address,
    required double longitude,
    required double latitude,
    required BranchStatus status,
  }) = _BranchInfoResponse;

  factory BranchInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$BranchInfoResponseFromJson(json);
}
