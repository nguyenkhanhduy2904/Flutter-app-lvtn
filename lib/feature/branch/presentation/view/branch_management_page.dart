import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_fit_tabs.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

enum _BranchFilter {
  all(null),
  active(BranchStatus.ACTIVE),
  inactive(BranchStatus.INACTIVE);

  const _BranchFilter(this.status);

  /// Null asks for every branch.
  final BranchStatus? status;
}

class BranchManagementPage extends ConsumerStatefulWidget {
  const BranchManagementPage({super.key});

  @override
  ConsumerState<BranchManagementPage> createState() =>
      _BranchManagementPageState();
}

class _BranchManagementPageState extends ConsumerState<BranchManagementPage> {
  _BranchFilter _filter = _BranchFilter.all;

  // kept here because state.page only moves once a request succeeds
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(1));
  }

  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(branchListViewModelProvider.notifier)
        .getBranchList(status: _filter.status, page: page);
  }

  void _changeFilter(_BranchFilter filter) {
    if (filter == _filter) return;

    setState(() => _filter = filter);
    _load(1);
  }

  Future<void> _openBranchForm({BranchInfoResponse? branch}) async {
    await context.push('/branch', extra: branch);
    // reload however the form was left, it may have saved before closing
    await _load(_requestedPage);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchListViewModelProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_branchs,
        leading: const AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: ShadIconButton(
              icon: const Icon(LucideIcons.plus),
              onPressed: _openBranchForm,
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == BranchListLoadStatus.loading,
        child: Column(
          children: [
            AppFitTabs<_BranchFilter>(
              value: _filter,
              onChanged: _changeFilter,
              labels: {
                _BranchFilter.all: l10n.home_tag_all,
                _BranchFilter.active: l10n.active2,
                _BranchFilter.inactive: l10n.inactive2,
              },
            ),
            Expanded(child: _buildBody(state)),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: AppPaginate(
          currentPage: state.page,
          totalPage: state.totalPage,
          enabled: state.status == BranchListLoadStatus.success,
          onPageChanged: _load,
        ),
      ),
    );
  }

  Widget _buildBody(BranchListState state) {
    switch (state.status) {
      case BranchListLoadStatus.loading:
      case BranchListLoadStatus.success:
        return _BranchList(
          branches: state.branches,
          isLoading: state.status == BranchListLoadStatus.loading,
          onRefresh: () => _load(state.page),
          onEdit: (branch) => _openBranchForm(branch: branch),
        );

      case BranchListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case BranchListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }
}

class _BranchList extends StatelessWidget {
  const _BranchList({
    required this.branches,
    required this.isLoading,
    required this.onRefresh,
    required this.onEdit,
  });

  final List<BranchInfoResponse> branches;
  final bool isLoading;
  final RefreshCallback onRefresh;
  final ValueChanged<BranchInfoResponse> onEdit;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        // an empty list stays scrollable, so pull-to-refresh works
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: branches.isEmpty ? 1 : branches.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (branches.isNotEmpty) {
            final branch = branches[index];
            return _BranchRow(
              key: ValueKey(branch.id),
              branch: branch,
              onEdit: () => onEdit(branch),
            );
          }
          // nothing to report until the response is in
          if (isLoading) return const SizedBox.shrink();
          return Center(child: Text(context.l10n.noDataAvailable));
        },
      ),
    );
  }
}

class _BranchRow extends StatelessWidget {
  const _BranchRow({super.key, required this.branch, required this.onEdit});

  final BranchInfoResponse branch;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    // different shapes, so the state doesn't rely on color alone
    final (icon, color, status) = switch (branch.status) {
      BranchStatus.ACTIVE => (
        LucideIcons.circleCheck,
        theme.colorScheme.positive,
        l10n.active2,
      ),
      BranchStatus.INACTIVE => (
        LucideIcons.circleOff,
        theme.colorScheme.mutedForeground,
        l10n.inactive2,
      ),
    };

    return ShadItem.outline(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Flexible(
            child: Text(
              branch.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Tooltip(
            message: status,
            child: Icon(icon, size: 16, color: color),
          ),
        ],
      ),
      description: Text(
        branch.address,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      actions: Tooltip(
        message: l10n.edit,
        child: ShadIconButton.ghost(
          icon: const Icon(LucideIcons.pencil, size: 16),
          onPressed: onEdit,
        ),
      ),
    );
  }
}
