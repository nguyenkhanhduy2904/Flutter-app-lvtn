import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/repo/order_repository.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/share/model/address.dart';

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
      debugPrint('Errors: ${response.data?.errors}');
      debugPrint('Delivery fee: ${response.data?.deliveryFee}');
      debugPrint('Ready: ${response.data?.readyToPlaceOrder}');
    } catch (error, stackTrace) {
      state = state.copyWith(
        loadStatus: OrderPreviewLoadStatus.failure,
        error: "Error load preview order",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> loadBranches() async {
    state = state.copyWith(branchListStatus: BranchListLoadStatus.loading);

    try {
      final repo = ref.read(branchRepositoryProvider);
      final response = await repo.getBranchesList(BranchStatus.ACTIVE, 0, 20);
      state = state.copyWith(
        branchInfos: response.data?.content ?? [],
        branchListStatus: BranchListLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        branchListStatus: BranchListLoadStatus.failure,
        error: "Error loading branches",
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

  void updateAddress(Address address) {
    final request = state.request;

    if (request == null) {
      return;
    }
    final updateAddress = request.copyWith(
      address: address.fullAddress,
      longitude: address.longitude,
      latitude: address.latitude,
    );
    _updateRequest(updateAddress);
  }

  void updateBranch(String? branchId) {
    if (branchId == null) {
      return;
    }
    final request = state.request;
    if (request == null) {
      return;
    }
    final updateBranch = request.copyWith(branchId: branchId);

    _updateRequest(updateBranch);
  }

  void updatePhone(String? phone) {
    if (phone == null) {
      return;
    }
    final request = state.request;
    if (request == null) {
      return;
    }
    final updatePhone = request.copyWith(phone: phone);
    _updateRequest(updatePhone);
  }

  Future<void> _updateRequest(OrderPreviewRequest request) async {
    state = state.copyWith(request: request);
    debugPrint("Update preview called");

    await previewOrder(request);
  }

  void updateVouchers(
    VoucherResponse? orderVoucher,
    VoucherResponse? deliveryVoucher,
  ) {
    final request = state.request;
    if (request == null) return;

    final updated = request.copyWith(
      userOrderVoucherId: orderVoucher?.userVoucherId,
      userDeliveryVoucherId: deliveryVoucher?.userVoucherId,
    );

    _updateRequest(updated);
  }

  void removeVoucher({required bool isOrderVoucher}) {
    final request = state.request;
    if (request == null) return;

    _updateRequest(
      isOrderVoucher
          ? request.copyWith(userOrderVoucherId: null)
          : request.copyWith(userDeliveryVoucherId: null),
    );
  }

  Future<void> sendCreateOrder(OrderCreateRequest request) async {
    state = state.copyWith(
      submitStatus: OrderSubmitStatus.submitting,
      error: null,
    );

    try {
      final repo = ref.read(orderRepositoryProvider);
      final response = await repo.createOrder(request);

      state = state.copyWith(
        submitResponse: response.data,
        submitStatus: OrderSubmitStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        submitStatus: OrderSubmitStatus.failure,
        submitError: "Error submit order",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
