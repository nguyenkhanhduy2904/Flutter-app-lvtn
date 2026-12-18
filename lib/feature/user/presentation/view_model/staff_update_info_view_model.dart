import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/update_staff_info_state.dart';

final staffUpdateInfoViewModelProvider =
    NotifierProvider<StaffUpdateInfoViewModel, UpdateStaffInfoState>(
      StaffUpdateInfoViewModel.new,
    );

class StaffUpdateInfoViewModel extends Notifier<UpdateStaffInfoState> {
  @override
  UpdateStaffInfoState build() {
    return UpdateStaffInfoState();
  }

  Future<void> loadBranches() async {
    state = state.copyWith(branchListLoadStatus: BranchListLoadStatus.loading);

    try {
      final repo = ref.read(branchRepositoryProvider);
      final response = await repo.getBranchesList(BranchStatus.ACTIVE, 0, 20);
      state = state.copyWith(
        branches: response.data?.content ?? [],
        branchListLoadStatus: BranchListLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        branchListLoadStatus: BranchListLoadStatus.failure,
        errorMessage: "Error loading branches",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> updateStaff({
    required String id,
    String? status,
    String? branchId,
  }) async {
    state = state.copyWith(
      updateStatus: UpdateStaffInfoStatus.submitting,
      errorMessage: null,
    );
    try {
      final repo = ref.read(userRepositoryProvider);
      final response = await repo.updateStaff(
        id,
        status: status,
        branchId: branchId,
      );

      state = state.copyWith(
        updateStatus: UpdateStaffInfoStatus.success,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        updateStatus: UpdateStaffInfoStatus.failure,
        errorMessage: "Error update staff",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
