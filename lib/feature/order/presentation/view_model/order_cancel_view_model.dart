import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_cancel_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_history_view_model.dart';

final orderCancelViewModelProvider =
    NotifierProvider<OrderCancelViewModel, OrderCancelState>(
      OrderCancelViewModel.new,
    );

class OrderCancelViewModel extends Notifier<OrderCancelState> {
  @override
  OrderCancelState build() {
    return OrderCancelState();
  }

  Future<void> cancelOrder({required String id}) async {
    state = state.copyWith(
      cancelStatus: OrderCancelStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.cancelOrder(id: id);

      state = state.copyWith(
        cancelStatus: OrderCancelStatus.success,
        response: response.data,
      );
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    } catch (error, stackTrace) {
      state = state.copyWith(
        cancelStatus: OrderCancelStatus.failure,
        errorMessage: "Error Cancel order",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
