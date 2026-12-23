import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'homepage_state.freezed.dart';

@freezed
abstract class HomepageState with _$HomepageState {
  const HomepageState._();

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

    // Pagination of `tags`. Pages are 1-based; 0 means nothing loaded yet.
    @Default(0) int tagsPage,
    @Default(1) int tagsTotalPages,
    @Default(TagListLoadStatus.initial) TagListLoadStatus tagsLoadMoreStatus,

    // Pagination of `products`. Pages are 1-based; 0 means nothing loaded yet.
    @Default(0) int productsPage,
    @Default(1) int productsTotalPages,
    @Default(ProductListLoadStatus.initial)
    ProductListLoadStatus productsLoadMoreStatus,

    /// Tags the `products` list is currently filtered by; empty means all.
    @Default([]) List<String> selectedTagIds,
  }) = _HomepageState;

  bool get hasMoreTags => tagsPage > 0 && tagsPage < tagsTotalPages;

  bool get hasMoreProducts =>
      productsPage > 0 && productsPage < productsTotalPages;
}
