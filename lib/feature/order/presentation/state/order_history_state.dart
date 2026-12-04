import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';

part 'order_history_state.freezed.dart';

enum OrderHistoryInitialLoadStatus { initial, loading, success, failure }

enum OrderHistoryInfLoadStatus { initial, loading, success, failure }

@freezed
abstract class OrderHistoryState with _$OrderHistoryState {
  const factory OrderHistoryState({
    @Default(OrderHistoryInitialLoadStatus.initial)
    OrderHistoryInitialLoadStatus loadStatus,
    OrderStatus? orderStatus,
    String? error,
    @Default([]) List<OrderSummaryResponse> orderResponses,
    @Default(0) int currentPage,
    @Default(1) int totalPage,
    @Default(OrderHistoryInfLoadStatus.initial)
    OrderHistoryInfLoadStatus infLoadStatus,
    String? infError,
  }) = _OrderHistoryState;
}
