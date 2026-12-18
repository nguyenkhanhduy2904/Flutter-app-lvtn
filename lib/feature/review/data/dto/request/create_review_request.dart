import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/order_item_review_request.dart';

part 'create_review_request.freezed.dart';
part 'create_review_request.g.dart';

@freezed
abstract class CreateReviewRequest with _$CreateReviewRequest {
  const factory CreateReviewRequest({
   required List<OrderItemReviewRequest> orderItemReviews,
  }) = _CreateReviewRequest;

  factory CreateReviewRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateReviewRequestFromJson(json);
}
