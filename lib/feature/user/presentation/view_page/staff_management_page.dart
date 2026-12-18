import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/staff_list_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/staff_list_view_model.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/update_staff_info_dialog.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class StaffManagementPage extends ConsumerStatefulWidget {
  const StaffManagementPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _StaffManagementPageState();
}

class _StaffManagementPageState extends ConsumerState<StaffManagementPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(staffListViewModelProvider.notifier).getStaffList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffListViewModelProvider);
    final vm = ref.read(staffListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_staffs,
        leading: AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: _openCreateStaff,
              icon: Icon(LucideIcons.plus),
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == StaffListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
    );
  }

  Widget _buildBody(StaffListState state) {
    switch (state.status) {
      case StaffListLoadStatus.loading:
      case StaffListLoadStatus.success:
        return _buildStaffList(state);
      case StaffListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () =>
                ref.read(staffListViewModelProvider.notifier).getStaffList(),
            child: Text(l10n.retry),
          ),
        );
      case StaffListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStaffList(StaffListState state) {
    final columns = [
      AppTableColumn<StaffInfo>(
        title: l10n.name,
        width: 200,
        builder: (staff) => Text(
          staff.info.displayName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      AppTableColumn<StaffInfo>(
        title: l10n.status,
        builder: (staff) {
          final status = staff.info.status;

          final color = switch (status) {
            "ACTIVE" => Colors.green,
            "INACTIVE " => Colors.grey,
            _ => Colors.grey,
          };

          return Text(
            status,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<StaffInfo>(
        title: l10n.action,
        width: 200,
        builder: (staff) => IconButton(
          onPressed: () {
            _openForm(staff);
          },
          icon: Icon(Icons.edit),
        ),
      ),
    ];

    return SizedBox(
      width: double.infinity,
      child: AppTable(items: state.response, columns: columns),
    );
  }

  Widget _buildPaginate(StaffListViewModel vm, StaffListState state) {
    if (state.status != StaffListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getStaffList(page: page);
      },
    );
  }

  Future<void> _openCreateStaff() async {
    final created = await context.push<bool>(
      '/create-staff',
    ); // your route path

    if (created == true && mounted) {
      final state = ref.read(staffListViewModelProvider);
      ref
          .read(staffListViewModelProvider.notifier)
          .getStaffList(page: state.page);
    }
  }

  Future<void> _openForm(StaffInfo staff) async {
    final updated = await showShadDialog<bool>(
      context: context,
      builder: (_) => UpdateStaffInfoDialog(staffInfo: staff),
    );

    if (updated == true && mounted) {
      final state = ref.read(staffListViewModelProvider);
      ref
          .read(staffListViewModelProvider.notifier)
          .getStaffList(page: state.page); // stay on the current page
    }
  }
}
