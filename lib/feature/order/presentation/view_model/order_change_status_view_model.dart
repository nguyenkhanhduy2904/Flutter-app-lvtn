import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_change_status_state.dart';

final orderChangeStatusViewModelProvider =
    NotifierProvider<OrderChangeStatusViewModel, OrderChangeStatusState>(
      OrderChangeStatusViewModel.new,
    );

class OrderChangeStatusViewModel extends Notifier<OrderChangeStatusState> {
  @override
  OrderChangeStatusState build() {
    return OrderChangeStatusState();
  }

  Future<void> changeStatus({
    required String id,
    required OrderStatus status,
  }) async {
    state = state.copyWith(
      statusStatus: OrderChangeStatusStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.changeOrderStatus(
        id: id,
        orderStatus: status,
      );

      state = state.copyWith(
        statusStatus: OrderChangeStatusStatus.success,
        orderResponse: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        statusStatus: OrderChangeStatusStatus.failure,
        errorMessage: "Error changing status",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
