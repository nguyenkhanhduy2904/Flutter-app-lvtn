import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/branch_order_state.dart';

final branchOrderViewModelProvider =
    NotifierProvider.autoDispose<BranchOrderViewModel, BranchOrderState>(
      BranchOrderViewModel.new,
    );

class BranchOrderViewModel extends Notifier<BranchOrderState> {
  @override
  BranchOrderState build() {
    return BranchOrderState();
  }

  Future<void> getBranchOrders({
    required String id,
    List<OrderStatus>? status,
    int size = 20,
    int page = 1,
  }) async {
    state = state.copyWith(
      listStatus: BranchOrderListStatus.loading,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.getBranchOrders(
        status?.map((s) => s.name).toList(),
        size,
        page - 1,
        id,
      );

      state = state.copyWith(
        listStatus: BranchOrderListStatus.success,
        orderResponses: response.data?.content ?? [],
        totalPage: response.data?.totalPages ?? 1,
        currentPage: page,
        orderStatus: status,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        listStatus: BranchOrderListStatus.failure,
        error: "Error loading branch status",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
