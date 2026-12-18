import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/branch_ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/branch_ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/branch_ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/branch_ingredient_import_dialog.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';

class BranchIngredientManagePage extends ConsumerStatefulWidget {
  const BranchIngredientManagePage({super.key});

  @override
  ConsumerState<BranchIngredientManagePage> createState() =>
      _BranchIngredientManagePageState();
}

class _BranchIngredientManagePageState
    extends ConsumerState<BranchIngredientManagePage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final branchId = ref.read(currentBranchIdProvider);
      if (branchId != null) _load(branchId);
    });
  }

  Future<void> _load(String branchId, {int page = 1}) {
    return ref
        .read(branchIngredientListViewModelProvider.notifier)
        .getBranchIngredients(branchId: branchId, page: page);
  }

  @override
  Widget build(BuildContext context) {
    final branchId = ref.watch(currentBranchIdProvider);
    final state = ref.watch(branchIngredientListViewModelProvider);

    // load once the branch becomes available (e.g. after a staff-info retry)
    ref.listen<String?>(currentBranchIdProvider, (prev, next) {
      if (next != null && prev != next) _load(next);
    });

    if (branchId == null) {
      return Scaffold(
        appBar: AppAppBar(title: l10n.branch_stock, leading: AppBackButton()),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.staff_branch_load_failed),
              const SizedBox(height: 8),
              AppButton(
                variant: AppButtonVariant.outline,
                onPressed: () =>
                    ref.read(authViewModelProvider.notifier).restoreSession(),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppAppBar(title: l10n.branch_stock, leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.status == BranchIngredientListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state, branchId))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(state, branchId)),
    );
  }

  Widget _buildBody(BranchIngredientListState state, String branchId) {
    switch (state.status) {
      case BranchIngredientListLoadStatus.loading:
      case BranchIngredientListLoadStatus.success:
        return _buildList(state, branchId);
      case BranchIngredientListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(branchId, page: state.page),
            child: Text(l10n.retry),
          ),
        );
      case BranchIngredientListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildList(BranchIngredientListState state, String branchId) {
    final columns = [
      AppTableColumn<BranchIngredientDto>(
        width: 150,
        title: l10n.name,
        builder: (item) => Text(
          item.ingredient.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      AppTableColumn<BranchIngredientDto>(
        width: 110,
        title: l10n.quantity,
        builder: (item) => Text('${item.quantity} ${item.ingredient.unit}'),
      ),
      AppTableColumn<BranchIngredientDto>(
        title: l10n.status,
        builder: (item) {
          final color = switch (item.status) {
            'IN_STOCK' => Colors.green,
            'OUT_OF_STOCK' => Colors.red,
            _ => Colors.grey,
          };

          return Text(
            item.status,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<BranchIngredientDto>(
        width: 70,
        title: l10n.action,
        builder: (item) => IconButton(
          onPressed: () => _openImportForm(item, branchId),
          icon: const Icon(Icons.add_box_outlined),
        ),
      ),
    ];

    return AppTable(items: state.branchIngredients, columns: columns);
  }

  Widget _buildPaginate(BranchIngredientListState state, String branchId) {
    if (state.status != BranchIngredientListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) => _load(branchId, page: page),
    );
  }

  Future<void> _openImportForm(
    BranchIngredientDto item,
    String branchId,
  ) async {
    final result = await AppDialog.show<bool>(
      context: context,
      builder: (_) => BranchIngredientImportDialog(
        branchId: branchId,
        branchIngredient: item,
      ),
    );

    if (!mounted) return;

    if (result == true) {
      final state = ref.read(branchIngredientListViewModelProvider);
      await _load(branchId, page: state.page);
    }
  }
}
