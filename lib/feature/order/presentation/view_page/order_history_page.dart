import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_history_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_history_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_summary_item.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class OrderHistoryPage extends ConsumerStatefulWidget {
  const OrderHistoryPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderHistoryPageState();
}

class _OrderHistoryPageState extends ConsumerState<OrderHistoryPage> {
  OrderFilter _filter = OrderFilter.ongoing;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    });
  }

  Future<void> _refresh() =>
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderHistoryViewModelProvider);

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.orderHistory,
        leading: AppBackButton(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildFilters(),
          Expanded(
            child: AppLoadingOverlay(
              // pull-to-refresh has its own spinner, so only block the
              // screen on the first load
              isLoading:
                  state.loadStatus == OrderHistoryInitialLoadStatus.loading &&
                  state.orderResponses.isEmpty,
              child: _buildBody(state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final l10n = context.l10n;
    final labels = {
      OrderFilter.ongoing: l10n.orders_ongoing,
      OrderFilter.completed: l10n.orders_completed,
      OrderFilter.failed: l10n.orders_failed,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final f in OrderFilter.values)
            f == _filter
                ? ShadButton(
                    size: ShadButtonSize.sm,
                    onPressed: () {},
                    child: Text(labels[f]!),
                  )
                : ShadButton.outline(
                    size: ShadButtonSize.sm,
                    onPressed: () => setState(() => _filter = f),
                    child: Text(labels[f]!),
                  ),
        ],
      ),
    );
  }

  Widget _buildBody(OrderHistoryState state) {
    // TODO: your real status field name on the summary response
    final orders = [
      for (final o in state.orderResponses)
        if (o.status.group == _filter) o,
    ];

    return RefreshIndicator(
      onRefresh: _refresh,
      child: orders.isEmpty
          // must stay scrollable, or pull-to-refresh doesn't work when empty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 120),
                Center(child: Text(context.l10n.no_orders_in_group)),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: orders.length,
              itemBuilder: (_, i) => OrderSummaryItem(
                order: orders[i],
                onTap: () => context.push('/order/${orders[i].orderId}'),
              ),
            ),
    );
  }
}
