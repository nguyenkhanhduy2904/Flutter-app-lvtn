import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/create_product_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/create_product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';

part 'product_create_state.freezed.dart';

enum ProductCreateStep { basics, images, options, sizes, review }

@freezed
abstract class ProductCreateState with _$ProductCreateState {
  const factory ProductCreateState({
    @Default(ProductCreateStep.basics) ProductCreateStep step,

    @Default([]) List<TagResponse> tags,

    @Default([]) List<IngredientDto> ingredients,

    @Default(ProductFormLoadStatus.initial) ProductFormLoadStatus formStatus,
    String? error,
    @Default(ProductSubmitStatus.idle) ProductSubmitStatus submitStatus,
    @Default(ProductDraft()) ProductDraft draft,

    CreateProductResponse? response,
  }) = _ProductCreateState;
}
