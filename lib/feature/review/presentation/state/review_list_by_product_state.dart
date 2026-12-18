import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';

part 'review_list_by_product_state.freezed.dart';

enum ReviewListLoadStatus { initial, loading, success, failure }

@freezed
abstract class ReviewListByProductState with _$ReviewListByProductState {
  const factory ReviewListByProductState({
    @Default(ReviewListLoadStatus.initial) ReviewListLoadStatus listStatus,
    String? errorMessage,
    @Default([]) List<OrderItemReviewResponse> response,
    @Default(0) int currentPage,
    @Default(1) int totalPage,
  }) = _ReviewListByProductState;
}
