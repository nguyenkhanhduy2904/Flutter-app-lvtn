// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_review_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderItemReviewRequest _$OrderItemReviewRequestFromJson(
  Map<String, dynamic> json,
) => _OrderItemReviewRequest(
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  orderItemId: json['orderItemId'] as String,
);

Map<String, dynamic> _$OrderItemReviewRequestToJson(
  _OrderItemReviewRequest instance,
) => <String, dynamic>{
  'rating': instance.rating,
  'comment': instance.comment,
  'orderItemId': instance.orderItemId,
};
