// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_item_review_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderItemReviewResponse _$OrderItemReviewResponseFromJson(
  Map<String, dynamic> json,
) => _OrderItemReviewResponse(
  id: json['id'] as String,
  orderItemId: json['orderItemId'] as String,
  sizeName: json['sizeName'] as String?,
  optionsName: (json['optionsName'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  userName: json['userName'] as String,
  userAvatarUrl: json['userAvatarUrl'] as String?,
  rating: (json['rating'] as num).toInt(),
  comment: json['comment'] as String?,
  createdAt: const UtcDateTimeConverter().fromJson(json['createdAt'] as String),
  updatedAt: const UtcDateTimeConverter().fromJson(json['updatedAt'] as String),
);

Map<String, dynamic> _$OrderItemReviewResponseToJson(
  _OrderItemReviewResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'orderItemId': instance.orderItemId,
  'sizeName': instance.sizeName,
  'optionsName': instance.optionsName,
  'userName': instance.userName,
  'userAvatarUrl': instance.userAvatarUrl,
  'rating': instance.rating,
  'comment': instance.comment,
  'createdAt': const UtcDateTimeConverter().toJson(instance.createdAt),
  'updatedAt': const UtcDateTimeConverter().toJson(instance.updatedAt),
};
