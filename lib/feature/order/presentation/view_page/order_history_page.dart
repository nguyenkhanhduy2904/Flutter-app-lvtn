import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_history_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_history_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_summary_item.dart';
import 'package:go_router/go_router.dart';

class OrderHistoryPage extends ConsumerStatefulWidget {
  const OrderHistoryPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderHistoryPageState();
}

class _OrderHistoryPageState extends ConsumerState<OrderHistoryPage> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderHistoryViewModelProvider);
    return Scaffold(
      appBar: AppAppBar(title: "Order History", leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.loadStatus == OrderHistoryInitialLoadStatus.loading,
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(OrderHistoryState state) {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (final order in state.orderResponses)
            OrderSummaryItem(
              order: order,
              onTap: () {
                context.push('/order/${order.orderId}');
              },
            ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}
