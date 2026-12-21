import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'homepage_state.freezed.dart';

@freezed
abstract class HomepageState with _$HomepageState {
  const factory HomepageState({
    @Default(ProductListLoadStatus.initial)
    ProductListLoadStatus productListStatus,
    @Default(TagListLoadStatus.initial) TagListLoadStatus tagListLoadStatus,

    @Default([]) List<ProductSummaryResponse> products,
    @Default([]) List<TagResponse> tags,

    @Default(ProductListLoadStatus.initial)
    ProductListLoadStatus bestSellStatus,
    @Default([]) List<ProductSummaryResponse> bestSell,

    @Default(ProductListLoadStatus.initial)
    ProductListLoadStatus newArriveStatus,
    @Default([]) List<ProductSummaryResponse> newArrive,

    String? bestSellerError,
    String? newArrivalError,

    String? productsError,
    String? tagsError,
  }) = _HomepageState;
}
