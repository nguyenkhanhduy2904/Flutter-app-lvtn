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

  Future<void> getVouchers({String? status, int? size, int page = 1}) async {
    state = state.copyWith(
      listStatus: VoucherListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.getVouchers(status, page-1 , state.pageSize);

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
