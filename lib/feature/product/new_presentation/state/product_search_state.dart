import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';

part 'product_search_state.freezed.dart';
part 'product_search_state.g.dart';

enum ProductSearchStatus { initial, loading, success, failure }

@freezed
abstract class ProductSearchState with _$ProductSearchState {
  const factory ProductSearchState({
    @Default(ProductSearchStatus.initial) ProductSearchStatus status,
    @Default('') String query,
    @Default([]) List<ProductSummaryResponse> results,
    String? errorMessage,
  }) = _ProductSearchState;

  factory ProductSearchState.fromJson(Map<String, dynamic> json) =>
      _$ProductSearchStateFromJson(json);
}
