import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_history_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_history_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_status_label.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class OrderHistoryPage extends ConsumerStatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  ConsumerState<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends ConsumerState<OrderHistoryPage> {
  final _scrollController = ScrollController();
  OrderFilter _filter = OrderFilter.ongoing;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Set when the filter changes while a page request is still in flight, so
  /// the reset to page 1 happens once that request has landed.
  bool _resetToFirstPage = false;

  bool get _isLoading =>
      ref.read(orderHistoryViewModelProvider).loadStatus ==
      OrderHistoryInitialLoadStatus.loading;

  void _scrollToTop() {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  /// Reloads the page the user is on (page 1 before anything has loaded).
  Future<void> _refresh() async {
    if (_isLoading) return;
    final current = ref.read(orderHistoryViewModelProvider).currentPage;
    await ref
        .read(orderHistoryViewModelProvider.notifier)
        .getOrders(page: current < 1 ? 1 : current);
  }

  void _goToPage(int page) {
    final state = ref.read(orderHistoryViewModelProvider);
    final isSamePage = page == state.currentPage;
    final isOutOfRange = page < 1 || page > state.totalPage;
    if (_isLoading || isSamePage || isOutOfRange) return;

    _scrollToTop();
    ref.read(orderHistoryViewModelProvider.notifier).getOrders(page: page);
  }

  /// The filter is applied to the loaded page, so no request is needed unless
  /// the user is past page 1: then go back to the first page.
  void _selectFilter(OrderFilter filter) {
    if (filter == _filter) return;
    setState(() => _filter = filter);
    _scrollToTop();

    final state = ref.read(orderHistoryViewModelProvider);
    if (_isLoading) {
      _resetToFirstPage = true;
    } else if (state.currentPage > 1) {
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    }
  }

  void _onStateChanged(OrderHistoryState? previous, OrderHistoryState next) {
    final wasLoading =
        previous?.loadStatus == OrderHistoryInitialLoadStatus.loading;
    final isLoading = next.loadStatus == OrderHistoryInitialLoadStatus.loading;
    if (!wasLoading || isLoading) return;

    // A failed page change keeps the old page on screen, so say it failed.
    if (next.loadStatus == OrderHistoryInitialLoadStatus.failure &&
        next.orderResponses.isNotEmpty) {
      AppToast.error(context, title: context.l10n.orders_load_failed);
    }

    if (_resetToFirstPage) {
      _resetToFirstPage = false;
      if (next.currentPage > 1) {
        ref.read(orderHistoryViewModelProvider.notifier).getOrders();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderHistoryViewModelProvider);
    ref.listen(orderHistoryViewModelProvider, _onStateChanged);

    // Shown even for a single page (both buttons disabled), but not while
    // there is nothing to page: first load, or a failed first load.
    final showPaginate =
        state.orderResponses.isNotEmpty ||
        state.loadStatus == OrderHistoryInitialLoadStatus.success;

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.orderHistory,
        leading: AppBackButton(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FilterTabs(value: _filter, onChanged: _selectFilter),
          Expanded(child: _buildBody(state)),
          if (showPaginate)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: AppPaginate(
                  currentPage: state.currentPage < 1 ? 1 : state.currentPage,
                  totalPage: state.totalPage < 1 ? 1 : state.totalPage,
                  onPageChanged: _goToPage,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody(OrderHistoryState state) {
    final isLoading = state.loadStatus == OrderHistoryInitialLoadStatus.loading;
    final hasData = state.orderResponses.isNotEmpty;

    // pull-to-refresh has its own spinner, so skeletons are for the first load
    if (isLoading && !hasData) return const _OrderListSkeleton();

    final orders = [
      for (final o in state.orderResponses)
        if (o.status.group == _filter) o,
    ];

    Widget content;
    if (state.loadStatus == OrderHistoryInitialLoadStatus.failure && !hasData) {
      content = _MessageState(
        icon: LucideIcons.circleAlert,
        title: context.l10n.orders_load_failed,
        action: AppButton(
          variant: AppButtonVariant.outline,
          onPressed: _refresh,
          child: Text(context.l10n.retry),
        ),
      );
    } else if (orders.isEmpty) {
      content = _MessageState(
        icon: LucideIcons.receipt,
        title: context.l10n.no_orders_in_group,
        // the filter only sees the loaded page; other pages may have matches
        description: state.totalPage > 1
            ? context.l10n.orders_empty_on_page
            : context.l10n.orders_empty_description,
      );
    } else {
      content = _OrderList(
        controller: _scrollController,
        orders: orders,
        onTap: (order) => context.push('/order/${order.orderId}'),
      );
    }

    // stays scrollable in every state, or pull-to-refresh stops working
    return RefreshIndicator(
      onRefresh: _refresh,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: isLoading ? 0.5 : 1,
        child: content,
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.value, required this.onChanged});

  final OrderFilter value;
  final ValueChanged<OrderFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = {
      OrderFilter.ongoing: l10n.orders_ongoing,
      OrderFilter.completed: l10n.orders_completed,
      OrderFilter.failed: l10n.orders_failed,
    };

    final theme = ShadTheme.of(context);
    // same defaults ShadTab uses when it lays out its label
    final labelStyle = theme.tabsTheme.tabTextStyle ?? theme.textTheme.small;
    final tabPadding =
        (theme.tabsTheme.tabPadding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6))
            .resolve(Directionality.of(context))
            .horizontal;
    final textScaler = MediaQuery.textScalerOf(context);

    double labelWidth(String text) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: labelStyle),
        textDirection: Directionality.of(context),
        textScaler: textScaler,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Non-scrollable tabs split the width equally. If the longest
          // label needs more than its share (narrow phone, Vietnamese, large
          // text scale), let the tabs size to their labels and scroll instead
          // of clipping.
          final slot = constraints.maxWidth / OrderFilter.values.length;
          final needed =
              labels.values.map(labelWidth).reduce((a, b) => a > b ? a : b) +
              tabPadding +
              2; // rounding slack
          final fits = needed <= slot;

          return ShadTabs<OrderFilter>(
            value: value,
            onChanged: onChanged,
            gap: 0,
            scrollable: !fits,
            tabs: [
              for (final f in OrderFilter.values)
                ShadTab<OrderFilter>(
                  value: f,
                  child: Text(labels[f]!, maxLines: 1, softWrap: false),
                ),
            ],
          );
        },
      ),
    );
  }
}

sealed class _Entry {
  const _Entry();
}

class _HeaderEntry extends _Entry {
  const _HeaderEntry(this.label);
  final String label;
}

class _OrderEntry extends _Entry {
  const _OrderEntry(this.order);
  final OrderSummaryResponse order;
}

class _OrderList extends StatelessWidget {
  const _OrderList({
    required this.controller,
    required this.orders,
    required this.onTap,
  });

  final ScrollController controller;
  final List<OrderSummaryResponse> orders;
  final ValueChanged<OrderSummaryResponse> onTap;

  /// Date headers between orders, in the order the server returned them.
  List<_Entry> _entries(AppLocalizations l10n) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final entries = <_Entry>[];
    String? lastLabel;

    for (final order in orders) {
      final created = order.createdAt.toLocal();
      final day = DateTime(created.year, created.month, created.day);
      final daysAgo = today.difference(day).inDays;
      final label = daysAgo <= 0
          ? l10n.orders_group_today
          : daysAgo == 1
          ? l10n.orders_group_yesterday
          : l10n.orders_group_earlier;

      if (label != lastLabel) {
        entries.add(_HeaderEntry(label));
        lastLabel = label;
      }
      entries.add(_OrderEntry(order));
    }
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final entries = _entries(context.l10n);

    return ListView.builder(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: entries.length,
      itemBuilder: (context, i) {
        final entry = entries[i];
        switch (entry) {
          case _HeaderEntry():
            return _GroupHeader(label: entry.label);
          case _OrderEntry():
            // no divider above the first row of a group or below the last
            final nextIsOrder =
                i + 1 < entries.length && entries[i + 1] is _OrderEntry;
            return Column(
              children: [
                _OrderRow(order: entry.order, onTap: () => onTap(entry.order)),
                if (nextIsOrder)
                  const AppSeparator(
                    direction: SeparatorDirection.horizontal,
                    margin: EdgeInsets.symmetric(horizontal: 16),
                  ),
              ],
            );
        }
      },
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        label,
        style: theme.textTheme.small.copyWith(
          color: theme.colorScheme.mutedForeground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.order, required this.onTap});

  final OrderSummaryResponse order;
  final VoidCallback onTap;

  static final _dateFormat = DateFormat('dd/MM/yyyy · HH:mm');

  String get _shortId => order.orderId.length <= 8
      ? order.orderId.toUpperCase()
      : order.orderId.substring(0, 8).toUpperCase();

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _dateFormat.format(order.createdAt.toLocal()),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.p.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '#$_shortId',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.muted,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  CurrencyFormatter.format(order.finalPrice),
                  style: theme.textTheme.p.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                _StatusLabel(status: order.status),
              ],
            ),
            const SizedBox(width: 8),
            Icon(
              LucideIcons.chevronRight,
              size: 16,
              color: theme.colorScheme.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }
}

/// Badges flag orders that need attention; a finished order is plain text.
class _StatusLabel extends StatelessWidget {
  const _StatusLabel({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final text = Text(status.label(context.l10n));

    // No default branch: a new OrderStatus gives a compile error here.
    return switch (status) {
      OrderStatus.PENDING ||
      OrderStatus.CANCELLED => ShadBadge.secondary(child: text),
      OrderStatus.PREPARING ||
      OrderStatus.DELIVERING => ShadBadge.outline(child: text),
      OrderStatus.REJECTED ||
      OrderStatus.DELIVERY_FAILED => ShadBadge.destructive(child: text),
      OrderStatus.COMPLETED => Text(
        status.label(context.l10n),
        style: ShadTheme.of(context).textTheme.muted,
      ),
    };
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.title,
    this.description,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(32, 96, 32, 32),
      children: [
        Icon(icon, size: 32, color: theme.colorScheme.mutedForeground),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
        ),
        if (description != null) ...[
          const SizedBox(height: 4),
          Text(
            description!,
            textAlign: TextAlign.center,
            style: theme.textTheme.muted,
          ),
        ],
        if (action != null) ...[
          const SizedBox(height: 24),
          Center(child: action),
        ],
      ],
    );
  }
}

class _OrderListSkeleton extends StatelessWidget {
  const _OrderListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      itemBuilder: (_, _) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SkeletonBar(width: 140, height: 16),
                  SizedBox(height: 6),
                  _SkeletonBar(width: 80, height: 12),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _SkeletonBar(width: 80, height: 16),
                SizedBox(height: 6),
                _SkeletonBar(width: 56, height: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.muted,
        borderRadius: BorderRadius.circular(4),
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}
