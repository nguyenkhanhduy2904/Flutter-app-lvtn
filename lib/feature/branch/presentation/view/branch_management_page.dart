import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BranchManagementPage extends ConsumerStatefulWidget {
  const BranchManagementPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BranchManagementPage();
}

class _BranchManagementPage extends ConsumerState<BranchManagementPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;


  @override 
  void initState() {
    
    super.initState();
    Future.microtask((){
      ref.read(branchListViewModelProvider.notifier).getBranchList();
    });
  }




  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchListViewModelProvider);
    final vm = ref.read(branchListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_branchs,
        leading: AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: () {}, icon: Icon(LucideIcons.plus)),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == BranchListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
    );
  }

  Widget _buildBody(BranchListState state) {
    // final hasData = state.tags.isNotEmpty;

    switch (state.status) {
      case BranchListLoadStatus.loading:
      case BranchListLoadStatus.success:
        return _buildBranchList(state);
      case BranchListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => {
              ref.read(branchListViewModelProvider.notifier).getBranchList(),
            },
            child: Text(l10n.retry),
          ),
        );

      case BranchListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBranchList(BranchListState state) {
    final columns = [
      AppTableColumn<BranchInfoResponse>(
        title: l10n.name,
        width: 200,
        builder: (branch) =>
            Text(branch.name, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      AppTableColumn<BranchInfoResponse>(
        title: l10n.status,
        builder: (tag) {
          final status = tag.status;

          final color = switch (status) {
            BranchStatus.ACTIVE => Colors.green,
            BranchStatus.INACTIVE => Colors.grey,
          };

          return Text(
            status.name,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<BranchInfoResponse>(
        title: l10n.action,
        builder: (tag) => IconButton(
          onPressed: () {
            // _openBranchForm(tag: tag);
          },
          icon: Icon(Icons.edit),
        ),
      ),
    ];

    return SizedBox(
      width: double.infinity,
      child: AppTable(items: state.branches, columns: columns),
    );
  }

  Widget _buildPaginate(BranchListViewModel vm, BranchListState state) {
    if (state.status != BranchListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getBranchList(page: page);
      },
    );
  }
}
