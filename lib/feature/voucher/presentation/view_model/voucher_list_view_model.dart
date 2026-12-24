import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/repository/voucher_repository.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/voucher_list_state.dart';

final voucherListViewModelProvider =
    NotifierProvider<VoucherListViewModel, VoucherListState>(
      VoucherListViewModel.new,
    );

class VoucherListViewModel extends Notifier<VoucherListState> {
  @override
  VoucherListState build() {
    return VoucherListState();
  }

  /// Switches one voucher on or off, then swaps the updated voucher into the list.
  /// `ok` says whether it worked; `error` is what went wrong when it did not.
  Future<({bool ok, Object? error})> updateStatus(
    String voucherId,
    String status,
  ) async {
    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.updateStatus(voucherId, status);
      final updated = response.data!;

      // Replace only the changed voucher, so the list does not reload.
      state = state.copyWith(
        vouchers: [
          for (final voucher in state.vouchers)
            voucher.voucherId == voucherId ? updated : voucher,
        ],
      );
      return (ok: true, error: null);
    } catch (error, stackTrace) {
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      return (ok: false, error: error);
    }
  }

  Future<void> getVouchers({String? status, int? size, int page = 1}) async {
    state = state.copyWith(
      listStatus: VoucherListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.getVouchers(status, page - 1, state.pageSize);

      state = state.copyWith(
        vouchers: response.data?.content ?? [],
        currentPage: page,
        totalPage: response.data!.totalPages,
        listStatus: VoucherListLoadStatus.success,

        status: status,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        listStatus: VoucherListLoadStatus.failure,
        errorMessage: "Error loading your vouchers",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
