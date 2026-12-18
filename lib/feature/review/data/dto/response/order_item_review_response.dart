import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'order_item_review_response.freezed.dart';
part 'order_item_review_response.g.dart';

@freezed
abstract class OrderItemReviewResponse with _$OrderItemReviewResponse {
  const factory OrderItemReviewResponse({
    required String id,
    required String orderItemId,
    String? sizeName,
    List<String>? optionsName,
    required String userName,
    String? userAvatarUrl,
    required int rating,
    String? comment,
    @UtcDateTimeConverter() required DateTime createdAt,
    @UtcDateTimeConverter() required DateTime updatedAt,
  }) = _OrderItemReviewResponse;

  factory OrderItemReviewResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderItemReviewResponseFromJson(json);
}
