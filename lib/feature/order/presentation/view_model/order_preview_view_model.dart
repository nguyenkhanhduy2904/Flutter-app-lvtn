import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';

final orderPreviewViewModelProvider =
    NotifierProvider.autoDispose<OrderPreviewViewModel, OrderPreviewState>(
      OrderPreviewViewModel.new,
    );

class OrderPreviewViewModel extends Notifier<OrderPreviewState> {
  @override
  OrderPreviewState build() {
    return OrderPreviewState();
  }

  Future<void> previewOrder(OrderPreviewRequest request) async {
    state = state.copyWith(
      request: request,
      loadStatus: OrderPreviewLoadStatus.loading,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.previewOrder(request);

      state = state.copyWith(
        response: response.data,
        loadStatus: OrderPreviewLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        loadStatus: OrderPreviewLoadStatus.failure,
        error: "Error load preview order",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void removeLine(String lineId) {
    final request = state.request;

    if (request == null) return;

    final updatedItems = request.items
        .where((line) => line.lineId != lineId)
        .toList();

    _updateRequest(request.copyWith(items: updatedItems));
  }

  Future<void> _updateRequest(OrderPreviewRequest request) async {
    state = state.copyWith(request: request);

    await previewOrder(request);
  }
}
