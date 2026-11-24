import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'product_detail_state.freezed.dart';

@freezed
abstract class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState({
    @Default(ProductInfoLoadStatus.initial) ProductInfoLoadStatus status,
    String? errorMessage,
    ProductResponse? product,
    @Default(TagListLoadStatus.initial) TagListLoadStatus tagStatus,
    @Default([]) List<TagResponse> tags,
    @Default(IngredientListLoadStatus.initial)
    IngredientListLoadStatus ingredientStatus,
    @Default([]) List<IngredientDto> ingredients,
  }) = _ProductDetailState;
}
