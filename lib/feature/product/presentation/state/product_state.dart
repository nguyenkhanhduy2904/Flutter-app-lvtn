import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';

part 'product_state.freezed.dart';

enum FormLoadStatus { initial, loading, success, failure }

enum ProductSubmitStatus { idle, submitting, failure, success }

enum ProductInfoLoadStatus { initial, loading, success, failure }

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState({
    // @Default(false) bool isCreatingProduct,
    // @Default(false) bool isLoadingFormData,
    // @Default(false) bool hasLoadedFormData,
    @Default(ProductInfoLoadStatus.initial)
    ProductInfoLoadStatus productLoadStatus,
    @Default(ProductSubmitStatus.idle) ProductSubmitStatus submitStatus,
    @Default(FormLoadStatus.initial) FormLoadStatus formLoadStatus,

    String? errorMessage,
    String? formDataErrorMessage,
    String? productLoadErrorMessage,
    ProductResponse? response,

    @Default([]) List<TagResponse> tags,
    @Default([]) List<IngredientDto> ingredients,
    @Default([]) List<BranchInfoResponse> branches,
  }) = _ProductState;
}
