import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_data_table.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class BranchListPage extends ConsumerStatefulWidget {
  const BranchListPage({super.key});

  @override
  ConsumerState<BranchListPage> createState() => _BranchListPageState();
}

class _BranchListPageState extends ConsumerState<BranchListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(branchListViewModelProvider.notifier).getBranchList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchListViewModelProvider);

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Branch list page"));
  }

  Widget _buildBody(BranchListState state) {
    final hasData = state.branches.isNotEmpty;

    switch (state.status) {
      case BranchListLoadStatus.initial:
        return const Center(child: CircularProgressIndicator());

      case BranchListLoadStatus.loading:
        // first load: spinner. Page change: keep the table, it shows its own overlay
        return hasData
            ? _buildBranchList(state)
            : const Center(child: CircularProgressIndicator());

      case BranchListLoadStatus.failure:
        // failed page change: keep showing the old rows
        return hasData
            ? _buildBranchList(state)
            : Center(
                child: ElevatedButton(
                  onPressed: () => ref
                      .read(branchListViewModelProvider.notifier)
                      .getBranchList(
                        status: state.searchStatus,
                        page: state.page,
                      ),
                  child: const Text('Retry'),
                ),
              );

      case BranchListLoadStatus.success:
        return _buildBranchList(state);
    }
  }

  Widget _buildBranchList(BranchListState state) {
    return AppDataTable<BranchInfoResponse>(
      items: state.branches,
      columns: [
        AppDataColumn(title: 'Name', cell: (_, branch) => Text(branch.name)),
        AppDataColumn(
          title: '',
          width: 90,
          cell: (_, branch) => ShadButton.ghost(
            onPressed: () {
              context.push('/branch', extra: branch);
            },
            child: const Text('Edit'),
          ),
        ),
      ],
      page: state.page,
      pageSize: state.pageSize,
      totalItems: state.totalItems,
      onPageChanged: (p) => ref
          .read(branchListViewModelProvider.notifier)
          .getBranchList(status: state.searchStatus, page: p),
      isLoading: state.status == BranchListLoadStatus.loading,
    );
  }
}
