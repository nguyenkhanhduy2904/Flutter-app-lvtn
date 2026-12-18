import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';


part 'product_list_state.freezed.dart';




@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState({
    @Default(ProductListLoadStatus.initial) ProductListLoadStatus status,
    String? error,
    @Default([]) List<ProductSummaryResponse> productList,

    @Default(1) int page, // 1-based, as the UI shows it
    @Default(20) int pageSize,
    @Default(1) int totalPage,
    @Default(0) int totalItems,

    // the active filters, kept so paging doesn't drop them
    String? searchName,
    @Default([]) List<String> searchTagIds,
    @Default(false) bool matchAllTags,
  }) = _ProductListState;


}
