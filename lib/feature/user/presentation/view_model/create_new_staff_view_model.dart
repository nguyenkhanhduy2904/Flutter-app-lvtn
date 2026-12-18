import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/register_request.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/create_new_staff_state.dart';

final createNewStaffViewModelProvider =
    NotifierProvider<CreateNewStaffViewModel, CreateNewStaffState>(
      CreateNewStaffViewModel.new,
    );

class CreateNewStaffViewModel extends Notifier<CreateNewStaffState> {
  @override
  CreateNewStaffState build() {
    return CreateNewStaffState();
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

  Future<void> createNewStaff({
    required String branchId,
    required RegisterRequest request,
  }) async {
    state = state.copyWith(
      createStatus: CreateNewStaffStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.registerStaff(branchId, request);

      state = state.copyWith(
        createStatus: CreateNewStaffStatus.success,
        response: response.data,
      ); // the resposne should be staff info, but we probably didnt need it anyway
    } catch (error, stackTrace) {
      state = state.copyWith(
        createStatus: CreateNewStaffStatus.failure,
        errorMessage: "Error create staff",
      );
      if (error is DioException) {
        debugPrint('URL: ${error.requestOptions.uri}');
        debugPrint('Body: ${error.response?.data}');
      }
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
