import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/staff_list_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/staff_list_view_model.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/update_staff_info_dialog.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_fit_tabs.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/branch_select.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const double _kPagePadding = 16;
const double _kActionWidth = 40;
// filter value meaning "don't filter"
const String _kAll = '';

class StaffManagementPage extends ConsumerStatefulWidget {
  const StaffManagementPage({super.key});
  @override
  ConsumerState<StaffManagementPage> createState() =>
      _StaffManagementPageState();
}

class _StaffManagementPageState extends ConsumerState<StaffManagementPage> {
  final _searchController = TextEditingController();

  // applied filters; paging, refresh and retry reuse them
  String? _searchName;
  String _status = _kAll;
  String _branchId = _kAll;

  // kept here because state.page only moves once a request succeeds
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(1));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(staffListViewModelProvider.notifier)
        .getStaffList(
          page: page,
          name: _searchName,
          status: _status == _kAll ? null : _status,
          branchId: _branchId == _kAll ? null : _branchId,
        );
  }

  void _search() {
    final name = _searchController.text.trim();
    _searchName = name.isEmpty ? null : name;
    _load(1);
  }

  void _filterStatus(String status) {
    setState(() => _status = status);
    _load(1);
  }

  void _filterBranch(String branchId) {
    if (branchId == _branchId) return;
    setState(() => _branchId = branchId);
    _load(1);
  }

  Future<void> _openCreateStaff() async {
    final created = await context.push<bool>('/create-staff');

    if (created == true && mounted) {
      await _load(ref.read(staffListViewModelProvider).page);
    }
  }

  Future<void> _openForm(StaffInfo staff) async {
    final updated = await AppDialog.show<bool>(
      context: context,
      builder: (_) => UpdateStaffInfoDialog(staffInfo: staff),
    );

    if (updated == true && mounted) {
      // stay on the current page
      await _load(ref.read(staffListViewModelProvider).page);
      if (!mounted) return;

      // the edit can move the last row of a page out of the current filter
      final state = ref.read(staffListViewModelProvider);
      if (state.status == StaffListLoadStatus.success &&
          state.response.isEmpty &&
          state.page > 1) {
        await _load(state.page - 1);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffListViewModelProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_staffs,
        leading: const AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Tooltip(
              message: l10n.create_staff,
              child: ShadIconButton(
                icon: const Icon(LucideIcons.plus),
                onPressed: _openCreateStaff,
              ),
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == StaffListLoadStatus.loading,
        child: Column(
          children: [
            _buildFilters(),
            Expanded(child: SizedBox.expand(child: _buildBody(state))),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: AppPaginate(
          currentPage: state.page,
          totalPage: state.totalPage,
          enabled: state.status == StaffListLoadStatus.success,
          onPageChanged: _load,
        ),
      ),
    );
  }

  Widget _buildFilters() {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            _kPagePadding,
            _kPagePadding,
            _kPagePadding,
            0,
          ),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: AppInputField(
                  controller: _searchController,
                  placeholder: l10n.filter_search_name,
                  onSubmitted: (_) => _search(),
                ),
              ),
              Tooltip(
                message: l10n.filter_search,
                child: ShadIconButton.outline(
                  icon: const Icon(LucideIcons.search, size: 16),
                  onPressed: _search,
                ),
              ),
            ],
          ),
        ),
        // brings its own page padding
        AppFitTabs<String>(
          value: _status,
          labels: {
            _kAll: l10n.home_tag_all,
            'ACTIVE': l10n.active2,
            'INACTIVE': l10n.inactive2,
          },
          onChanged: _filterStatus,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
          child: BranchSelect(
            scope: 'staff-filter',
            allLabel: l10n.filter_all_branches,
            onChanged: _filterBranch,
          ),
        ),
      ],
    );
  }

  Widget _buildBody(StaffListState state) {
    switch (state.status) {
      case StaffListLoadStatus.loading:
      case StaffListLoadStatus.success:
        return _StaffList(
          staffs: state.response,
          isLoading: state.status == StaffListLoadStatus.loading,
          onRefresh: () => _load(state.page),
          onEdit: _openForm,
        );

      case StaffListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case StaffListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }
}

class _StaffList extends StatelessWidget {
  const _StaffList({
    required this.staffs,
    required this.isLoading,
    required this.onRefresh,
    required this.onEdit,
  });

  final List<StaffInfo> staffs;
  final bool isLoading;
  final RefreshCallback onRefresh;
  final ValueChanged<StaffInfo> onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (staffs.isNotEmpty) const _StaffListHeader(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.separated(
              // an empty list stays scrollable, so pull-to-refresh works
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: _kPagePadding,
                vertical: 8,
              ),
              itemCount: staffs.isEmpty ? 1 : staffs.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (staffs.isNotEmpty) {
                  final staff = staffs[index];
                  return _StaffRow(
                    key: ValueKey(staff.info.id),
                    staff: staff,
                    onEdit: () => onEdit(staff),
                  );
                }
                // nothing to report until the response is in
                if (isLoading) return const SizedBox.shrink();
                return Center(child: Text(context.l10n.noDataAvailable));
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Column labels, lined up with [_StaffRow].
class _StaffListHeader extends StatelessWidget {
  const _StaffListHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = ShadTheme.of(context).textTheme.muted;

    return Padding(
      // the row's own padding (16) and border (1) on top of the page padding
      padding: const EdgeInsets.fromLTRB(
        _kPagePadding + 17,
        _kPagePadding,
        _kPagePadding + 17,
        0,
      ),
      child: Row(
        children: [
          Expanded(child: Text(l10n.name, style: style)),
          SizedBox(
            width: _kActionWidth,
            child: Text(
              l10n.action,
              style: style,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _StaffRow extends StatelessWidget {
  const _StaffRow({super.key, required this.staff, required this.onEdit});

  final StaffInfo staff;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);
    final phone = staff.info.phone;

    // different shapes, so the state doesn't rely on color alone
    final (icon, color, status) = switch (staff.info.status) {
      'ACTIVE' => (
        LucideIcons.circleCheck,
        theme.colorScheme.positive,
        l10n.active2,
      ),
      'INACTIVE' => (
        LucideIcons.circleOff,
        theme.colorScheme.mutedForeground,
        l10n.inactive2,
      ),
      final other => (
        LucideIcons.circleQuestionMark,
        theme.colorScheme.mutedForeground,
        other,
      ),
    };

    return ShadItem.outline(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Flexible(
            child: Text(
              staff.info.displayName,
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
        [
          staff.branch.name,
          if (phone != null && phone.isNotEmpty) phone,
        ].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: SizedBox(
        width: _kActionWidth,
        child: Tooltip(
          message: l10n.edit,
          child: ShadIconButton.ghost(
            icon: const Icon(LucideIcons.pencil, size: 16),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
