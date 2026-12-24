import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/create_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_state.dart';

final branchViewModelProvider = NotifierProvider<BranchViewModel, BranchState>(
  BranchViewModel.new,
);

class BranchViewModel extends Notifier<BranchState> {
  @override
  BranchState build() {
    return const BranchState();
  }

  Future<void> createBranch({
    required String name,
    required String address,
    required double longitude,
    required double latitude,
  }) async {
    state = state.copyWith(
      status: BranchSubmitStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(branchRepositoryProvider);
      final response = await repo.createBranch(
        CreateBranchRequest(
          name: name,
          address: address,
          longitude: longitude,
          latitude: latitude,
        ),
      );

      state = state.copyWith(
        status: BranchSubmitStatus.success,
        errorMessage: null,
        response: response.data?.branchInfoResponse,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: BranchSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> updateBranch({
    required String id,
    String? name,
    String? address,
    double? longitude,
    double? latitude,
    BranchStatus? status,
  }) async {
    state = state.copyWith(
      status: BranchSubmitStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(branchRepositoryProvider);
      final response = await repo.updateBranch(
        id,
        UpdateBranchRequest(
          name: name,
          address: address,
          longitude: longitude,
          latitude: latitude,
          status: status,
        ),
      );

      state = state.copyWith(
        status: BranchSubmitStatus.success,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: BranchSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
