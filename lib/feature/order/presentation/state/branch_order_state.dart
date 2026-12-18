import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';

part 'branch_order_state.freezed.dart';

enum BranchOrderListStatus { initial, loading, success, failure }

@freezed
abstract class BranchOrderState with _$BranchOrderState {
  const factory BranchOrderState({
    @Default(BranchOrderListStatus.initial) BranchOrderListStatus listStatus,
    List<OrderStatus>? orderStatus,
    String? error,
    @Default([]) List<OrderSummaryResponse> orderResponses,
    @Default(0) int currentPage,
    @Default(1) int totalPage,
  }) = _BranchOrderState;
}
