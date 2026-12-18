import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/create_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/repository/voucher_repository.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/create_voucher_state.dart';

final createVoucherViewModelProvider =
    NotifierProvider<CreateVoucherViewModel, CreateVoucherState>(
      CreateVoucherViewModel.new,
    );

class CreateVoucherViewModel extends Notifier<CreateVoucherState> {
  @override
  CreateVoucherState build() {
    return CreateVoucherState();
  }

  Future<void> createVoucher({required CreateVoucherRequest request}) async {
    state = state.copyWith(
      createStatus: CreateVoucherStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.createVoucher(request);

      state = state.copyWith(
        createStatus: CreateVoucherStatus.success,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        createStatus: CreateVoucherStatus.failure,
        errorMessage: "Error create voucher",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> loadbranches() async {
    state = state.copyWith(branchesStatus: BranchListLoadStatus.loading);

    try {
      final repo = ref.read(branchRepositoryProvider);
      final response = await repo.getBranchesList(null, 0, 20);

      state = state.copyWith(
        branches: response.data?.content ?? [],
        branchesStatus: BranchListLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        branchesStatus: BranchListLoadStatus.failure,
        errorMessage: "Error load branch for voucher",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
