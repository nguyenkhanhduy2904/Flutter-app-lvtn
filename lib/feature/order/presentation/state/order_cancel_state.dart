import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';

part 'order_cancel_state.freezed.dart';

enum OrderCancelStatus { idle, submitting, failure, success }

@freezed
abstract class OrderCancelState with _$OrderCancelState {
  const factory OrderCancelState({
    @Default(OrderCancelStatus.idle) OrderCancelStatus cancelStatus,
    String? errorMessage,
    OrderDetailResponse? response,
  }) = _OrderCancelState;
}
