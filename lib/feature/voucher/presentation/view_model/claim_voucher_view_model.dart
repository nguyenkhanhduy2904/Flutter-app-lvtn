import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/claim_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/repository/voucher_repository.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/claim_voucher_state.dart';

final claimVoucherViewModelProvider =
    NotifierProvider<ClaimVoucherViewModel, ClaimVoucherState>(
      ClaimVoucherViewModel.new,
    );

class ClaimVoucherViewModel extends Notifier<ClaimVoucherState> {
  @override
  ClaimVoucherState build() {
    return ClaimVoucherState();
  }

  Future<void> claimVoucher({required String code}) async {
    state = state.copyWith(
      claimStatus: ClaimVoucherStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(voucherRepositoryProvider);
      final response = await repo.claimVoucher(ClaimVoucherRequest(code: code));

      state = state.copyWith(
        claimStatus: ClaimVoucherStatus.success,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        claimStatus: ClaimVoucherStatus.failure,
        errorMessage: "Error claim status",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
