import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/branch/data/api/branch_api.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/create_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/create_branch_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';

final branchRepositoryProvider = Provider<BranchRepository>((ref) {
  return BranchRepository(BranchApi(ref.watch(interceptorDioProvider)));
});

class BranchRepository {
  BranchRepository(this._branchApi);

  final BranchApi _branchApi;

  Future<ApiResponse<CreateBranchResponse>> createBranch(
    CreateBranchRequest request,
  ) {
    return _branchApi.createBranch(request);
  }

  Future<ApiResponse<PageResponse<BranchInfoResponse>>> getBranchesList(
    BranchStatus? status,
    int page,
    int size, {
    // NON-UI CHANGE: optional name search
    String? name,
  }) {
    return _branchApi.getBranchList(status?.name, name, page, size);
  }

  Future<ApiResponse<BranchInfoResponse>> updateBranch(
    String id,
    UpdateBranchRequest request,
  ) {
    return _branchApi.updateBranch(id, request);
  }
}
