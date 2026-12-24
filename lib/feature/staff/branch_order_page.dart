import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/branch_order_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/branch_order_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_fit_tabs.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_summary_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BranchOrderPage extends ConsumerStatefulWidget {
  const BranchOrderPage({super.key, required this.branchId});

  final String branchId;

  @override
  ConsumerState<BranchOrderPage> createState() => _BranchOrderPageState();
}

class _BranchOrderPageState extends ConsumerState<BranchOrderPage> {
  static const _refreshSeconds = 45;

  OrderTabGroup _group = OrderTabGroup.newOrders;
  Timer? _refreshTimer;
  final _secondsToRefresh = ValueNotifier<int>(_refreshSeconds);

  /// The page last asked for. The state keeps the previous tab's page number
  /// when a load fails, so retry and refresh can't rely on it.
  int _page = 1;

  /// True while the latest load was started by the timer: no blocking spinner,
  /// and a failure keeps the orders already on screen.
  bool _silent = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
    _refreshTimer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _secondsToRefresh.dispose();
    super.dispose();
  }

  Future<void> _load({int page = 1, bool silent = false}) async {
    if (!mounted) return;
    _silent = silent;
    _page = page;
    await ref
        .read(branchOrderViewModelProvider.notifier)
        .getBranchOrders(
          id: widget.branchId,
          status: _group.statuses,
          page: page,
        );
  }

  bool get _isLoading =>
      ref.read(branchOrderViewModelProvider).listStatus ==
      BranchOrderListStatus.loading;

  void _tick() {
    if (_secondsToRefresh.value > 1) {
      _secondsToRefresh.value--;
      return;
    }
    _secondsToRefresh.value = _refreshSeconds;
    _autoRefresh();
  }

  void _autoRefresh() {
    final isOnScreen = ModalRoute.of(context)?.isCurrent ?? false;
    if (!isOnScreen ||
        _isLoading ||
        _group != OrderTabGroup.newOrders ||
        _page != 1) {
      return;
    }
    _load(silent: true);
  }

  void _selectGroup(OrderTabGroup group) {
    setState(() => _group = group);
    _load();
  }

  void _goToPage(int page) {
    if (_isLoading) return;
    _load(page: page);
  }

  Future<void> _openOrder(String orderId) async {
    final changed = await context.push<bool>('/staff/order/$orderId');
    if (!mounted || changed != true) return;

    await _load(page: _page);
    if (!mounted) return;

    // the changed order may have been the only one on the last page
    final state = ref.read(branchOrderViewModelProvider);
    if (state.listStatus == BranchOrderListStatus.success &&
        state.orderResponses.isEmpty &&
        _page > 1) {
      await _load(page: _page - 1);
    }
  }

  void _openMenu() {
    showShadSheet(
      context: context,
      side: ShadSheetSide.left,
      builder: (context) => ShadSheet(
        expandCrossSide: true,
        mainAxisAlignment: MainAxisAlignment.start,
        constraints: const BoxConstraints(maxWidth: 300),
        title: Text(context.l10n.staff_menu),
        scrollable: false,
        child: const _StaffMenu(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchOrderViewModelProvider);
    final isLoading = state.listStatus == BranchOrderListStatus.loading;
    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.managingOrder,
        leading: IconButton(
          onPressed: _openMenu,
          icon: const Icon(LucideIcons.menu),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // switching tabs mid-load could let the older response win
            AbsorbPointer(
              absorbing: isLoading,
              child: _GroupTabs(value: _group, onChanged: _selectGroup),
            ),
            // same tab and page that _autoRefresh reloads
            if (_group == OrderTabGroup.newOrders && _page == 1)
              _RefreshCountdown(
                secondsLeft: _secondsToRefresh,
                isRefreshing: isLoading && _silent,
              ),
            Expanded(child: _buildList(state)),
            // never hidden, only disabled
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: AppPaginate(
                currentPage: state.currentPage,
                totalPage: state.totalPage,
                enabled:
                    state.listStatus == BranchOrderListStatus.success ||
                    _silent,
                onPageChanged: _goToPage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BranchOrderState state) {
    final isLoading =
        state.listStatus == BranchOrderListStatus.initial ||
        state.listStatus == BranchOrderListStatus.loading;
    final isEmpty = state.orderResponses.isEmpty;
    final isFailure = state.listStatus == BranchOrderListStatus.failure;

    final Widget content;
    if (isFailure && !(_silent && !isEmpty)) {
      content = _ScrollableCenter(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Text(context.l10n.orders_load_failed),
            AppButton(
              variant: AppButtonVariant.outline,
              onPressed: () => _load(page: _page),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      );
    } else if (!isLoading && isEmpty) {
      content = _ScrollableCenter(child: Text(context.l10n.noOrdersHere));
    } else {
      content = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          for (final order in state.orderResponses)
            OrderSummaryItem(
              order: order,
              onTap: () => _openOrder(order.orderId),
            ),
        ],
      );
    }

    return RefreshIndicator(
      onRefresh: () => _load(page: _page),
      child: AppLoadingOverlay(
        isLoading: isLoading && !_silent,
        child: content,
      ),
    );
  }
}

class _GroupTabs extends StatelessWidget {
  const _GroupTabs({required this.value, required this.onChanged});

  final OrderTabGroup value;
  final ValueChanged<OrderTabGroup> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppFitTabs<OrderTabGroup>(
      value: value,
      onChanged: onChanged,
      labels: {
        for (final group in OrderTabGroup.values)
          group: group.label(context.l10n),
      },
    );
  }
}

class _RefreshCountdown extends StatelessWidget {
  const _RefreshCountdown({
    required this.secondsLeft,
    required this.isRefreshing,
  });

  final ValueListenable<int> secondsLeft;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 4,
        children: [
          Icon(
            LucideIcons.clock,
            size: 14,
            color: theme.colorScheme.mutedForeground,
          ),
          Flexible(
            child: ValueListenableBuilder<int>(
              valueListenable: secondsLeft,
              builder: (context, seconds, _) => Text(
                isRefreshing
                    ? context.l10n.staff_refreshing
                    : context.l10n.staff_refresh_in(seconds),
                style: theme.textTheme.muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Keeps a centered message scrollable, or pull-to-refresh stops working.
class _ScrollableCenter extends StatelessWidget {
  const _ScrollableCenter({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _StaffMenu extends ConsumerWidget {
  const _StaffMenu();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppButton(
                    alignment: MainAxisAlignment.start,
                    variant: AppButtonVariant.ghost,
                    onPressed: () => context.push('/branch-ingredient-manage'),
                    child: Text(context.l10n.manage_ingredients),
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: _StaffInfoRow(),
          ),
        ],
      ),
    );
  }
}

class _StaffInfoRow extends ConsumerWidget {
  const _StaffInfoRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final userInfo = ref.watch(authViewModelProvider).userInfo;
    final name = userInfo?.displayName.trim() ?? '';

    return Row(
      children: [
        const AppAvatar(placeholder: Icon(LucideIcons.user)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(name.isNotEmpty ? name : context.l10n.staff_default_name),
              Text(
                userInfo?.role == 'STAFF'
                    ? context.l10n.staff_default_name
                    : userInfo?.role ?? '',
                style: theme.textTheme.muted,
              ),
            ],
          ),
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.settings,
            size: 18,
            color: theme.colorScheme.primary,
          ),
          onPressed: () => context.push('/standalone-profile'),
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.logOut,
            size: 18,
            color: theme.colorScheme.destructive,
          ),
          onPressed: () => ref.read(authViewModelProvider.notifier).logout(),
        ),
      ],
    );
  }
}

enum OrderTabGroup {
  newOrders([OrderStatus.PENDING]),
  inProgress([OrderStatus.PREPARING, OrderStatus.DELIVERING]),
  done([OrderStatus.COMPLETED]),
  closed([
    OrderStatus.REJECTED,
    OrderStatus.CANCELLED,
    OrderStatus.DELIVERY_FAILED,
  ]);

  const OrderTabGroup(this.statuses);
  final List<OrderStatus> statuses;

  String label(AppLocalizations l10n) => switch (this) {
    OrderTabGroup.newOrders => l10n.staff_tab_new,
    OrderTabGroup.inProgress => l10n.staff_tab_in_progress,
    OrderTabGroup.done => l10n.staff_tab_done,
    OrderTabGroup.closed => l10n.staff_tab_closed,
  };
}
