import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/api/ingredient_api.dart';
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

final ingredientRepositoryProvider = Provider<IngredientRepository>((ref) {
  return IngredientRepository(IngredientApi(ref.watch(interceptorDioProvider)));
});

class IngredientRepository {
  IngredientRepository(this._ingredientApi);

  final IngredientApi _ingredientApi;

  Future<ApiResponse<CreateIngredientResponse>> createIngredient(
    CreateIngredientRequest request,
  ) {
    return _ingredientApi.createIngredient(request);
  }

  Future<ApiResponse<List<IngredientDto>>> getList(
    IngredientListRequest request,
  ) {
    return _ingredientApi.getIngredients(request);
  }

  Future<ApiResponse<PageResponse<IngredientDto>>> getIngredientList(
    String? name,
    int page,
    int size,
  ) {
    return _ingredientApi.getIngredientList(name, page, size);
  }

  Future<ApiResponse<UpdateIngredientResponse>> updateIngredient(
    String id,
    UpdateIngredientRequest request,
  ) {
    return _ingredientApi.updateIngredient(id, request);
  }

  Future<ApiResponse<PageResponse<BranchIngredientDto>>> getBranchIngredients(
    String branchId,
    int page,
    int size,
  ) {
    return _ingredientApi.getBranchIngredients(branchId, page, size);
  }

  Future<ApiResponse<IngredientDto>> importIngredient(
    ImportIngredientRequest request,
  ) {
    return _ingredientApi.importIngredient(request);
  }
}
