import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/staff_list_state.dart';

final staffListViewModelProvider =
    NotifierProvider<StaffListViewModel, StaffListState>(
      StaffListViewModel.new,
    );

class StaffListViewModel extends Notifier<StaffListState> {
  @override
  StaffListState build() {
    return StaffListState();
  }

  Future<void> getStaffList({
    String? status,
    // NON-UI CHANGE: branch and name filters, passed on to the repository
    String? branchId,
    String? name,
    int page = 1,
    int? size,
  }) async {
    state = state.copyWith(
      status: StaffListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(userRepositoryProvider);
      final reponse = await repo.getStaff(
        status,
        page - 1,
        size = 20,
        branchId: branchId, // NON-UI CHANGE
        name: name, // NON-UI CHANGE
      );
      state = state.copyWith(
        status: StaffListLoadStatus.success,
        page: page,
        totalPage: reponse.data!.totalPages,
        response: reponse.data!.content ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: StaffListLoadStatus.failure,
        errorMessage: "Error loading staff",
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
