// NON-UI CHANGE: loads, searches and pages the active branches of a dropdown
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_select_state.dart';

// one per dropdown (the key names it), so their searches don't affect each other
final branchSelectViewModelProvider = NotifierProvider.autoDispose
    .family<BranchSelectViewModel, BranchSelectState, String>(
      BranchSelectViewModel.new,
    );

class BranchSelectViewModel extends Notifier<BranchSelectState> {
  BranchSelectViewModel(this.scope);

  final String scope;

  static const _pageSize = 20;

  // bumped on every load, so a late response is dropped
  int _generation = 0;

  @override
  BranchSelectState build() => const BranchSelectState();

  Future<void> load({String? search}) async {
    final generation = ++_generation;

    state = state.copyWith(
      status: BranchListLoadStatus.loading,
      loadMoreStatus: BranchListLoadStatus.initial,
      search: search,
    );

    try {
      final response = await ref
          .read(branchRepositoryProvider)
          .getBranchesList(BranchStatus.ACTIVE, 0, _pageSize, name: search);
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(
        status: BranchListLoadStatus.success,
        branches: response.data?.content ?? [],
        page: 1,
        totalPage: response.data?.totalPages ?? 1,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(status: BranchListLoadStatus.failure);
      debugPrint('Error loading branches: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  /// Appends the next page, keeping the current search.
  Future<void> loadMore() async {
    if (state.status != BranchListLoadStatus.success || !state.hasMore) return;
    if (state.loadMoreStatus == BranchListLoadStatus.loading) return;

    final generation = _generation;
    final nextPage = state.page + 1;

    state = state.copyWith(loadMoreStatus: BranchListLoadStatus.loading);

    try {
      final response = await ref
          .read(branchRepositoryProvider)
          .getBranchesList(
            BranchStatus.ACTIVE,
            nextPage - 1,
            _pageSize,
            name: state.search,
          );
      if (!ref.mounted || generation != _generation) return;

      // a page can overlap the previous one if branches changed in between
      final knownIds = {for (final b in state.branches) b.id};
      state = state.copyWith(
        loadMoreStatus: BranchListLoadStatus.success,
        branches: [
          ...state.branches,
          ...response.data!.content.where((b) => !knownIds.contains(b.id)),
        ],
        page: nextPage,
        totalPage: response.data!.totalPages,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _generation) return;

      state = state.copyWith(loadMoreStatus: BranchListLoadStatus.failure);
      debugPrint('Error loading more branches: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
