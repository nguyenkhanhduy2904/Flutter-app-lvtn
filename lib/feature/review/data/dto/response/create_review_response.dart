import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';

part 'create_review_response.freezed.dart';
part 'create_review_response.g.dart';

@freezed
abstract class CreateReviewResponse with _$CreateReviewResponse {
  const factory CreateReviewResponse({
    List<OrderItemReviewResponse>? orderItemReviews,
  }) = _CreateReviewResponse;

  factory CreateReviewResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateReviewResponseFromJson(json);
}
