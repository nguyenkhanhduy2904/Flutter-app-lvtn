import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/branch_order_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/branch_order_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_summary_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class BranchOrderPage extends ConsumerStatefulWidget {
  const BranchOrderPage({super.key, required this.branchId});

  final String branchId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BranchOrderPageState();
}

class _BranchOrderPageState extends ConsumerState<BranchOrderPage> {
  OrderTabGroup _group = OrderTabGroup.newOrders;
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      _load();
    });
  }

  Future<void> _load({int page = 0}) {
    debugPrint(
      'load ${_group.name}: '
      '${_group.statuses.map((s) => s.name).toList()} page=$page',
    );
    return ref
        .read(branchOrderViewModelProvider.notifier)
        .getBranchOrders(
          id: widget.branchId,
          status: _group.statuses,
          page: page,
        );
  }

  void _openMenu() {
    showShadSheet(
      context: context,
      side: ShadSheetSide.left,
      builder: (context) => ShadSheet(
        expandCrossSide: true,
        mainAxisAlignment: MainAxisAlignment.start,
        constraints: const BoxConstraints(maxWidth: 300),
        title: Text(l10n.staff_menu),
        scrollable: false,
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              Expanded(child: _buildMenu()),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: _buildInfoSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchOrderViewModelProvider);

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.managingOrder,
        leading: IconButton(
          onPressed: () {
            _openMenu();
          },
          icon: Icon(Icons.menu),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildTabs(),
            Expanded(child: _buildList(state)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return ShadTabs<OrderTabGroup>(
      value: _group,
      onChanged: (group) {
        setState(() {
          _group = group;
          _load();
        });
      },
      tabs: [
        for (final g in OrderTabGroup.values)
          ShadTab(
            value: g,
            content: const SizedBox.shrink(),
            child: Text(g.label), // the list lives below
          ),
      ],
    );
  }

  Widget _buildList(BranchOrderState state) {
    final isLoading = state.listStatus == BranchOrderListStatus.loading;
    final isEmpty = state.orderResponses.isEmpty;

    final content;
    if (state.listStatus == BranchOrderListStatus.failure) {
      content = _pullableSection(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.error ?? "Error loading orders"),
            const SizedBox(height: 8),
            AppButton(
              variant: AppButtonVariant.secondary,
              onPressed: _load,
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      );
    } else if (!isLoading && isEmpty) {
      content = _pullableSection(Text(context.l10n.noOrdersHere));
    } else {
      content = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          for (final order in state.orderResponses)
            OrderSummaryItem(
              order: order,
              onTap: () async {
                final changed = await context.push<bool>(
                  '/staff/order/${order.orderId}',
                );
                if (!mounted || changed != true) return;

                final current = ref.read(branchOrderViewModelProvider);
                _load(page: current.currentPage);
              },
            ),
        ],
      );
    }
    return RefreshIndicator(
      onRefresh: () => _load(page: state.currentPage),
      child: AppLoadingOverlay(isLoading: isLoading, child: content),
    );
  }

  Widget _pullableSection(Widget child) {
    // this section was need for the refresh indicator to work, because it need an "overscroll" call back
    return LayoutBuilder(
      builder: (context, constrain) => SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constrain.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildMenu() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/branch-ingredient-manage");
            },
            child: Text(l10n.manage_ingredients),
          ),
        ],
      ),
    );
  }

  Widget? _buildInfoSection() {
    final info = ref.watch(authViewModelProvider);
    final auth = ref.read(authViewModelProvider.notifier);
    final userInfo = info.userInfo;

    return Row(
      children: [
        AppAvatar(placeholder: Icon(Icons.person)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                userInfo?.displayName.trim().isNotEmpty == true
                    ? userInfo!.displayName
                    : 'Staff',
              ),
              Text(
                userInfo?.role ?? '',
                style: ShadTheme.of(context).textTheme.muted,
              ),
            ],
          ),
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.settings,
            size: 18,
            color: ShadTheme.of(context).colorScheme.primary,
          ),
          onPressed: () {
            // TODO: setting
            context.push("/standalone-profile");
          },
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.logOut,
            size: 18,
            color: ShadTheme.of(context).colorScheme.destructive,
          ),
          onPressed: () {
            auth.logout();
          },
        ),
      ],
    );
  }
}

//Enum

enum OrderTabGroup {
  newOrders('New', [OrderStatus.PENDING]),
  inProgress('In progress', [OrderStatus.PREPARING, OrderStatus.DELIVERING]),
  done('Done', [OrderStatus.COMPLETED]),
  closed('Closed', [
    OrderStatus.REJECTED,
    OrderStatus.CANCELLED,
    OrderStatus.DELIVERY_FAILED,
  ]);

  const OrderTabGroup(this.label, this.statuses);
  final String label;
  final List<OrderStatus> statuses;
}
