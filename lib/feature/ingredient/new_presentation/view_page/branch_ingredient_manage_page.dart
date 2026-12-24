import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/branch_ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/branch_ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/branch_ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/branch_ingredient_import_dialog.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BranchIngredientManagePage extends ConsumerStatefulWidget {
  const BranchIngredientManagePage({super.key});

  @override
  ConsumerState<BranchIngredientManagePage> createState() =>
      _BranchIngredientManagePageState();
}

class _BranchIngredientManagePageState
    extends ConsumerState<BranchIngredientManagePage> {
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
        appBar: AppAppBar(
          title: context.l10n.branch_stock,
          leading: AppBackButton(),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(context.l10n.staff_branch_load_failed),
              const SizedBox(height: 8),
              AppButton(
                variant: AppButtonVariant.outline,
                onPressed: () =>
                    ref.read(authViewModelProvider.notifier).restoreSession(),
                child: Text(context.l10n.retry),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.branch_stock,
        leading: AppBackButton(),
        actions: [
          IconButton(
            onPressed: state.status == BranchIngredientListLoadStatus.loading
                ? null
                : () => _load(branchId, page: state.page),
            tooltip: MaterialLocalizations.of(
              context,
            ).refreshIndicatorSemanticLabel,
            icon: const Icon(LucideIcons.refreshCw),
          ),
        ],
      ),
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
            child: Text(context.l10n.retry),
          ),
        );
      case BranchIngredientListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildList(BranchIngredientListState state, String branchId) {
    // an empty list while loading is not "no data" yet
    if (state.status == BranchIngredientListLoadStatus.loading &&
        state.branchIngredients.isEmpty) {
      return const SizedBox.shrink();
    }

    final outOfStockTint = ShadTheme.of(
      context,
    ).colorScheme.destructive.withValues(alpha: .08);

    // the amount is never cut off, so its column grows and the name shrinks
    final quantityWidth = _quantityColumnWidth(state.branchIngredients);

    return LayoutBuilder(
      builder: (context, constraints) {
        const actionWidth = 72.0;

        final columns = [
          AppTableColumn<BranchIngredientDto>(
            // takes the remaining width; below the minimum the table scrolls
            width: max(96, constraints.maxWidth - quantityWidth - actionWidth),
            title: context.l10n.name,
            builder: (item) => _IngredientCell(item: item),
          ),
          AppTableColumn<BranchIngredientDto>(
            width: quantityWidth,
            title: context.l10n.quantity,
            builder: (item) => _QuantityCell(item: item),
          ),
          AppTableColumn<BranchIngredientDto>(
            width: actionWidth,
            title: context.l10n.action,
            builder: (item) => IconButton(
              onPressed: () => _openImportForm(item, branchId),
              tooltip: context.l10n.import_ingredient,
              icon: const Icon(Icons.add_box_outlined),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            ),
          ),
        ];

        return AppTable(
          items: state.branchIngredients,
          columns: columns,
          rowColor: (item) =>
              item.status == _outOfStock ? outOfStockTint : null,
        );
      },
    );
  }

  /// Wide enough for the longest amount or unit on this page.
  double _quantityColumnWidth(List<BranchIngredientDto> items) {
    final style = ShadTheme.of(context).textTheme.muted;
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(
        context,
      ).clamp(maxScaleFactor: _maxCellTextScale),
    );

    var textWidth = 0.0;
    for (final item in items) {
      for (final text in [
        TextSpan(text: '${item.quantity}', style: _amountStyle(style)),
        TextSpan(text: item.ingredient.unit, style: style),
      ]) {
        painter
          ..text = text
          ..layout();
        textWidth = max(textWidth, painter.width);
      }
    }
    painter.dispose();

    // 32 is the cell padding, 4 is slack for rounding
    return max(100, textWidth.ceilToDouble() + 36);
  }

  Widget _buildPaginate(BranchIngredientListState state, String branchId) {
    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      enabled: state.status == BranchIngredientListLoadStatus.success,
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

const _inStock = 'IN_STOCK';
const _outOfStock = 'OUT_OF_STOCK';

// table rows are a fixed 48px, so two lines can't grow much further
const _maxCellTextScale = 1.15;

TextStyle _amountStyle(TextStyle base) =>
    base.copyWith(fontWeight: FontWeight.bold);

/// Name with the stock status under it; out of stock also gets a warning icon.
class _IngredientCell extends StatelessWidget {
  const _IngredientCell({required this.item});

  final BranchIngredientDto item;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final (label, color) = switch (item.status) {
      _inStock => (
        context.l10n.stock_status_in_stock,
        theme.colorScheme.positive,
      ),
      _outOfStock => (
        context.l10n.stock_status_out_of_stock,
        theme.colorScheme.destructive,
      ),
      _ => (item.status, theme.colorScheme.mutedForeground),
    };

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: _maxCellTextScale,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (item.status == _outOfStock) ...[
                Icon(LucideIcons.triangleAlert, size: 16, color: color),
                const SizedBox(width: 4),
              ],
              Expanded(
                child: Text(
                  item.ingredient.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.muted.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

/// Amount with its unit under it, both always shown in full.
class _QuantityCell extends StatelessWidget {
  const _QuantityCell({required this.item});

  final BranchIngredientDto item;

  @override
  Widget build(BuildContext context) {
    final style = ShadTheme.of(context).textTheme.muted;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: _maxCellTextScale,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${item.quantity}',
            maxLines: 1,
            softWrap: false,
            style: _amountStyle(
              style,
            ).copyWith(color: ShadTheme.of(context).colorScheme.foreground),
          ),
          Text(
            item.ingredient.unit,
            maxLines: 1,
            softWrap: false,
            style: style,
          ),
        ],
      ),
    );
  }
}
