import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';

part 'order_detail_state.freezed.dart';

enum OrderDetailLoadStatus { initial, loading, success, failure }

@freezed
abstract class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState({
    @Default(OrderDetailLoadStatus.initial) OrderDetailLoadStatus loadStatus,
    String? error,
    OrderDetailResponse? orderResponse,
  }) = _OrderDetailState;
}
