import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'product_submit_form_state.freezed.dart';



@freezed
abstract class ProductSubmitFormState with _$ProductSubmitFormState {
  const factory ProductSubmitFormState({
    @Default(ProductSubmitStatus.idle) ProductSubmitStatus submitStatus,
    String? submitError,
    @Default(ProductInfoLoadStatus.initial) ProductInfoLoadStatus infoStatus,
    String? infoError,
    @Default(ProductFormLoadStatus.initial) ProductFormLoadStatus formStatus,
    String? formError,

    @Default([]) List<TagResponse> tags,
    @Default([]) List<IngredientDto> ingredients,
    ProductResponse? product,
  }) = _ProductSubmitFormState;
}
