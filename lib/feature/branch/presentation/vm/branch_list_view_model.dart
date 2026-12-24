import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';

final branchListViewModelProvider =
    NotifierProvider<BranchListViewModel, BranchListState>(
      BranchListViewModel.new,
    );

class BranchListViewModel extends Notifier<BranchListState> {
  @override
  BranchListState build() {
    return BranchListState();
  }

  Future<void> getBranchList({
    BranchStatus? status,
    int page = 1,
    int? size,
  }) async {
    final pageSize = size ?? state.pageSize;
    state = state.copyWith(
      status: BranchListLoadStatus.loading,
      errorMessage: null, // clear the old error on retry
    );

    try {
      final repo = ref.read(branchRepositoryProvider);

      final response = await repo.getBranchesList(status, page - 1, pageSize);
      final data = response.data;

      state = state.copyWith(
        status: BranchListLoadStatus.success,
        branches: data?.content ?? [],
        page: page,
        pageSize: pageSize,
        totalItems: data?.totalElements ?? 0,
        totalPage: data?.totalPages ?? 1,
        searchStatus: status,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: BranchListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
