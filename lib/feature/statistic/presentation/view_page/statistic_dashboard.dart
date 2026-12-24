import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/statistic/data/dto/response/statistic_response.dart';
import 'package:restaurant_app_fe/feature/statistic/presentation/state/statistic_state.dart';
import 'package:restaurant_app_fe/feature/statistic/presentation/view_model/statistic_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Admin summary for a date range picked by the user (last 30 days at first).
class StatisticDashboard extends ConsumerStatefulWidget {
  const StatisticDashboard({super.key});

  @override
  ConsumerState<StatisticDashboard> createState() => _StatisticDashboardState();
}

class _StatisticDashboardState extends ConsumerState<StatisticDashboard> {
  static const _defaultDays = 30;

  late final ShadDateTimeRange _initialRange;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // today counts as one of the days
    _initialRange = ShadDateTimeRange(
      start: DateTime(today.year, today.month, today.day - _defaultDays + 1),
      end: today,
    );

    Future.microtask(() => _load(_initialRange.start!, _initialRange.end!));
  }

  Future<void> _load(DateTime fromDay, DateTime toDay) {
    return ref
        .read(statisticViewModelProvider.notifier)
        .getStatistic(fromDay: fromDay, toDay: toDay);
  }

  /// Reloads the range that was requested last.
  Future<void> _refresh() async {
    final state = ref.read(statisticViewModelProvider);
    final fromDay = state.fromDay;
    final toDay = state.toDay;
    if (fromDay == null || toDay == null) return;

    await _load(fromDay, toDay);
  }

  void _onRangeChanged(ShadDateTimeRange? range) {
    final start = range?.start;
    final end = range?.end;
    // wait until both ends are picked
    if (start == null || end == null) return;

    _load(start, end);
  }

  void _onStateChanged(StatisticState? previous, StatisticState next) {
    // a failed refresh keeps the old figures on screen, so say it failed
    if (previous?.loadStatus == StatisticLoadStatus.loading &&
        next.loadStatus == StatisticLoadStatus.failure &&
        next.statistic != null) {
      AppToast.error(context, title: context.l10n.stats_load_failed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(statisticViewModelProvider);
    ref.listen(statisticViewModelProvider, _onStateChanged);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: _RangePicker(
            initialRange: _initialRange,
            onChanged: _onRangeChanged,
          ),
        ),
        Expanded(
          child: AppLoadingOverlay(
            // pull-to-refresh has its own spinner, so only block an empty page
            isLoading:
                state.loadStatus == StatisticLoadStatus.loading &&
                state.statistic == null,
            // stays scrollable in every state, or pull-to-refresh stops working
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [_buildContent(state)],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(StatisticState state) {
    final statistic = state.statistic;

    if (statistic != null) {
      final hasOrders =
          statistic.completedOrder > 0 || statistic.cancelledOrder > 0;
      if (!hasOrders) {
        return _Message(title: context.l10n.stats_no_orders);
      }
      return _Summary(statistic: statistic);
    }

    if (state.loadStatus == StatisticLoadStatus.failure) {
      return _Message(
        title: context.l10n.stats_load_failed,
        action: AppButton(
          variant: AppButtonVariant.outline,
          onPressed: _refresh,
          child: Text(context.l10n.retry),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _RangePicker extends StatelessWidget {
  const _RangePicker({required this.initialRange, required this.onChanged});

  final ShadDateTimeRange initialRange;
  final ValueChanged<ShadDateTimeRange?> onChanged;

  static final _dateFormat = DateFormat('dd/MM/yyyy');

  String _format(ShadDateTimeRange range) {
    final start = range.start;
    if (start == null) return '';
    final end = range.end;

    return end == null
        ? '${_dateFormat.format(start)} – …'
        : '${_dateFormat.format(start)} – ${_dateFormat.format(end)}';
  }

  @override
  Widget build(BuildContext context) {
    return ShadDatePicker.range(
      selected: initialRange,
      // the calendar opens on the month the range ends in
      initialMonth: initialRange.end,
      formatDateRange: _format,
      placeholder: Text(context.l10n.stats_pick_range),
      onRangeChanged: onChanged,
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.statistic});

  final StatisticResponse statistic;

  /// Revenue per completed order, rounded to whole dong.
  Decimal? get _averageOrder {
    if (statistic.completedOrder == 0) return null;
    final average =
        statistic.totalRevenue.toDouble() / statistic.completedOrder;
    return Decimal.parse(average.toStringAsFixed(0));
  }

  /// Share of cancelled orders among cancelled and completed ones.
  int get _cancelRate {
    final total = statistic.completedOrder + statistic.cancelledOrder;
    if (total == 0) return 0;
    return (statistic.cancelledOrder * 100 / total).round();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = statistic.bestBranch;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _StatCard(
          label: l10n.stats_revenue,
          value: CurrencyFormatter.format(statistic.totalRevenue),
          isHighlight: true,
        ),
        _StatRow(
          left: _StatCard(
            label: l10n.stats_completed_orders,
            value: '${statistic.completedOrder}',
          ),
          right: _StatCard(
            label: l10n.stats_cancelled_orders,
            value: '${statistic.cancelledOrder}',
            caption: l10n.stats_cancel_rate(_cancelRate),
          ),
        ),
        _StatRow(
          left: _StatCard(
            label: l10n.stats_items_sold,
            value: '${statistic.totalProductSold}',
          ),
          right: _StatCard(
            label: l10n.stats_average_order,
            value: CurrencyFormatter.format(_averageOrder),
          ),
        ),
        if (statistic.topProducts.isNotEmpty) ...[
          _SectionTitle(label: l10n.stats_top_products),
          _TopProducts(products: statistic.topProducts),
        ],
        if (branch != null) ...[
          _SectionTitle(label: l10n.stats_best_branch),
          _BestBranch(branch: branch),
        ],
      ],
    );
  }
}

/// Two cards side by side, stretched to the same height.
class _StatRow extends StatelessWidget {
  const _StatRow({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Expanded(child: left),
          Expanded(child: right),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    this.caption,
    this.isHighlight = false,
  });

  final String label;
  final String value;
  final String? caption;

  /// Larger value, for the main figure.
  final bool isHighlight;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final valueStyle = isHighlight ? theme.textTheme.h3 : theme.textTheme.h4;

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(label, style: theme.textTheme.muted),
          // shrinks long amounts instead of wrapping or clipping them
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: valueStyle),
          ),
          if (caption != null) Text(caption!, style: theme.textTheme.muted),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(
        label,
        style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _TopProducts extends StatelessWidget {
  const _TopProducts({required this.products});

  final List<ProductSummaryResponse> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        for (final (index, product) in products.indexed)
          ProductItem(
            name: product.name,
            description: '#${index + 1}',
            imageUrl: product.thumbnailImageUrl,
            price: CurrencyFormatter.format(product.unitPrice),
          ),
      ],
    );
  }
}

class _BestBranch extends StatelessWidget {
  const _BestBranch({required this.branch});

  final BranchInfoResponse branch;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            branch.name,
            style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(branch.address, style: theme.textTheme.muted),
        ],
      ),
    );
  }
}

/// Centered text for the empty and error states.
class _Message extends StatelessWidget {
  const _Message({required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 80, 16, 16),
      child: Column(
        spacing: 24,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.muted,
          ),
          ?action,
        ],
      ),
    );
  }
}
