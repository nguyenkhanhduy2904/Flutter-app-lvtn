import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:restaurant_app_fe/feature/order/data/dto/request/cart_item_request_dto.dart';

part 'order_preview_request.freezed.dart';
part 'order_preview_request.g.dart';

@freezed
abstract class OrderPreviewRequest with _$OrderPreviewRequest {
  const factory OrderPreviewRequest({
    String? branchId,
    String? address,
    String? phone,
    String? contactName,
    double? longitude,
    double? latitude,
    required String? userOrderVoucherId,
    required String? userDeliveryVoucherId,
    required List<CartItemRequestDto> items,
  }) = _OrderPreviewRequest;

  factory OrderPreviewRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderPreviewRequestFromJson(json);
}
