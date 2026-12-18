import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_item_review_request.freezed.dart';
part 'order_item_review_request.g.dart';

@freezed
abstract class OrderItemReviewRequest with _$OrderItemReviewRequest {
  const factory OrderItemReviewRequest({
    required int rating,
    String? comment,
    required String orderItemId,
  }) = _OrderItemReviewRequest;

  factory OrderItemReviewRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderItemReviewRequestFromJson(json);
}
