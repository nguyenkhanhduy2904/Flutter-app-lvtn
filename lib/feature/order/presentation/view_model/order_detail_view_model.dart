import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_detail_state.dart';

final orderDetailViewModelProvider =
    NotifierProvider.autoDispose<OrderDetailViewModel, OrderDetailState>(
      OrderDetailViewModel.new,
    );

class OrderDetailViewModel extends Notifier<OrderDetailState> {
  @override
  OrderDetailState build() {
    return OrderDetailState();
  }

  Future<void> getMyOrderDetail({required String id}) async {
    state = state.copyWith(
      loadStatus: OrderDetailLoadStatus.loading,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.getMyOrderDetail(id: id);

      state = state.copyWith(
        loadStatus: OrderDetailLoadStatus.success,
        orderResponse: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        loadStatus: OrderDetailLoadStatus.failure,
        error: "Can't load order detail",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getStaffOrderDetail({required String id}) async {
    state = state.copyWith(
      loadStatus: OrderDetailLoadStatus.loading,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.getStaffOrderDetail(id: id);

      state = state.copyWith(
        loadStatus: OrderDetailLoadStatus.success,
        orderResponse: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        loadStatus: OrderDetailLoadStatus.failure,
        error: "Can't load order detail",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
