import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/create_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/import_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/ingredient_list_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/update_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/branch_ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/create_ingredient_response.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/update_ingredient_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'ingredient_api.g.dart';

@RestApi()
abstract class IngredientApi {
  factory IngredientApi(Dio dio, {String baseUrl}) = _IngredientApi;

  @POST("/ingredient/create")
  Future<ApiResponse<CreateIngredientResponse>> createIngredient(
    @Body() CreateIngredientRequest request,
  );

  @GET("/ingredient")
  Future<ApiResponse<PageResponse<IngredientDto>>> getIngredientList(
    @Query("name") String? name,
    @Query("page") int page,
    @Query("size") int size,
  );
  @GET("/ingredient/list")
  Future<ApiResponse<List<IngredientDto>>> getIngredients(
    @Body() IngredientListRequest request,
  );

  @PATCH("/ingredient/{id}")
  Future<ApiResponse<UpdateIngredientResponse>> updateIngredient(
    @Path("id") String id,
    @Body() UpdateIngredientRequest request,
  );

  @GET("/ingredient/{branchId}/ingredients")
  Future<ApiResponse<PageResponse<BranchIngredientDto>>> getBranchIngredients(
    @Path("branchId") String branchId,
    @Query("page") int page,
    @Query("size") int size,
  );

  @PATCH("/ingredient/import")
  Future<ApiResponse<IngredientDto>> importIngredient(
    @Body() ImportIngredientRequest request,
  );
}
