import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/create_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/create_branch_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'branch_api.g.dart';

@RestApi()
abstract class BranchApi {
  factory BranchApi(Dio dio, {String baseUrl}) = _BranchApi;

  @POST("/branch/create")
  Future<ApiResponse<CreateBranchResponse>> createBranch(
    @Body() CreateBranchRequest request,
  );

  @GET('/branch/branches')
  Future<ApiResponse<PageResponse<BranchInfoResponse>>> getBranchList(
    @Query('status') String? status,
    // NON-UI CHANGE: branch name search
    @Query('name') String? name,
    @Query('page') int page,
    @Query('size') int size,
  );

  @PATCH("/branch/{id}")
  Future<ApiResponse<BranchInfoResponse>> updateBranch(
    @Path("id") String id,
    @Body() UpdateBranchRequest request,
  );
}
