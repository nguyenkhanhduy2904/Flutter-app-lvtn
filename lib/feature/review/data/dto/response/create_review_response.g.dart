// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_review_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateReviewResponse _$CreateReviewResponseFromJson(
  Map<String, dynamic> json,
) => _CreateReviewResponse(
  orderItemReviews: (json['orderItemReviews'] as List<dynamic>?)
      ?.map((e) => OrderItemReviewResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateReviewResponseToJson(
  _CreateReviewResponse instance,
) => <String, dynamic>{'orderItemReviews': instance.orderItemReviews};
