import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/repository/voucher_repository.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/my_voucher_list_state.dart';

final myVoucherListViewModelProvider =
    NotifierProvider<MyVoucherListViewModel, MyVoucherListState>(
      MyVoucherListViewModel.new,
    );

class MyVoucherListViewModel extends Notifier<MyVoucherListState> {
  @override
  MyVoucherListState build() {
    return MyVoucherListState();
  }

  Future<void> getMyVouchers(String? status, {int page = 1}) async {
    state = state.copyWith(
      listStatus: MyVoucherListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.getMyVouchers(
        status,
        page - 1,
        state.pageSize,
      );

      state = state.copyWith(
        myVouchers: response.data?.content ?? [],
        currentPage: page,
        totalPage: response.data!.totalPages,
        listStatus: MyVoucherListLoadStatus.success,
        status: status,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        listStatus: MyVoucherListLoadStatus.failure,
        errorMessage: "Error loading your vouchers",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
