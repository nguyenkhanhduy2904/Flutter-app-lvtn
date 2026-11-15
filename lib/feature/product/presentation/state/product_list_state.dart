// lib/feature/product/presentation/state/product_list_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';

part 'product_list_state.freezed.dart';

enum ProductListLoadStatus { initial, loading, success, failure }

@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState({
    @Default(ProductListLoadStatus.initial) ProductListLoadStatus status,
    @Default([]) List<ProductSummaryResponse> products,
    @Default(1) int page, // 1-based, as the UI shows it
    @Default(20) int pageSize,
    @Default(0) int totalItems,

    // the active filters, kept so paging doesn't drop them
    String? searchName,
    @Default([]) List<String> searchTagIds,
    @Default(false) bool matchAllTags,

    String? errorMessage,
  }) = _ProductListState;
}
