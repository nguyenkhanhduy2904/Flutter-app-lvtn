import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_history_state.dart';

final orderHistoryViewModelProvider =
    NotifierProvider<OrderHistoryViewModel, OrderHistoryState>(
      OrderHistoryViewModel.new,
    );

class OrderHistoryViewModel extends Notifier<OrderHistoryState> {
  @override
  OrderHistoryState build() {
    return OrderHistoryState();
  }

  Future<void> getOrders({
    OrderStatus? status,
    int size = 20,
    int page = 1,
  }) async {
    state = state.copyWith(
      loadStatus: OrderHistoryInitialLoadStatus.loading,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.getOrders(status?.name, size, page - 1);
      state = state.copyWith(
        loadStatus: OrderHistoryInitialLoadStatus.success,
        orderResponses: response.data?.content ?? [],
        totalPage: response.data?.totalPages ?? 1,
        currentPage: page,
        orderStatus: status,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        loadStatus: OrderHistoryInitialLoadStatus.failure,
        error: "Cant load order history",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
