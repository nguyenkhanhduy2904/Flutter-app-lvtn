import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/pickable_voucher.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/data/repository/voucher_repository.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/choose_voucher_list_state.dart';

final chooseVoucherViewModelProvider =
    NotifierProvider<ChooseVoucherViewModel, ChooseVoucherListState>(
      ChooseVoucherViewModel.new,
    );

class ChooseVoucherViewModel extends Notifier<ChooseVoucherListState> {
  @override
  ChooseVoucherListState build() {
    return ChooseVoucherListState();
  }

  Future<void> getPickableVouchers(int page) async {
    state = state.copyWith(
      listStatus: ChooseVoucherListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.getMyVouchers("UNUSED", page, state.pageSize);

      state = state.copyWith(
        pickableVoucher: response.data!.content.map(toPickable).toList(),
        currentPage: response.data!.number,
        totalPage: response.data!.totalPages,
        listStatus: ChooseVoucherListLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        listStatus: ChooseVoucherListLoadStatus.failure,
        errorMessage: "Error loading your vouchers",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  PickableVoucher toPickable(VoucherResponse v) {
    final now = DateTime.now();

    // cheap client-side hints; the server stays the real check
    if (v.endAt.isBefore(now)) {
      return PickableVoucher(
        voucher: v,
        isPickable: false,
        reason: PickableVoucherReason.expired,
      );
    }
    if (v.startAt.isAfter(now)) {
      return PickableVoucher(
        voucher: v,
        isPickable: false,
        reason: PickableVoucherReason.notStarted,
      );
    }

    return PickableVoucher(voucher: v, isPickable: true);
  }

  void toggleVoucher(VoucherResponse voucher) {
    final isOrder = voucher.voucherTarget == VoucherTarget.ORDER;
    final current = isOrder ? state.orderVoucher : state.deliveryVoucher;
    final next = current?.voucherId == voucher.voucherId ? null : voucher;

    state = isOrder
        ? state.copyWith(orderVoucher: next)
        : state.copyWith(deliveryVoucher: next);
  }
}
