import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/payment_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_change_status_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_detail_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_change_status_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class StaffOrderDetailPage extends ConsumerStatefulWidget {
  const StaffOrderDetailPage({super.key, required this.orderId});

  final String orderId;
  @override
  ConsumerState<StaffOrderDetailPage> createState() =>
      _StaffOrderDetailPageState();
}

class _StaffOrderDetailPageState extends ConsumerState<StaffOrderDetailPage> {
  // String _vnd(Decimal? v) => v == null
  //     ? '—'
  //     : '${NumberFormat.decimalPattern('vi').format(v.toDouble())}đ';

  // String _date(DateTime? d) =>
  //     d == null ? '--/--' : "${DateFormat('dd/MM/yyyy · HH:mm')}";

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(orderDetailViewModelProvider.notifier)
          .getStaffOrderDetail(id: widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderDetailViewModelProvider);
    // final vm = ref.read(orderDetailViewModelProvider.notifier);
    final changeStatusVM = ref.read(
      orderChangeStatusViewModelProvider.notifier,
    );
    final changeState = ref.watch(orderChangeStatusViewModelProvider);

    final status = state.orderResponse?.status;

    // any item with a failed stock check blocks "Prepare"
    final hasShortage =
        state.orderResponse?.items.any(
          (item) => item.itemStock?.enoughIngredient == false,
        ) ??
        false;

    ref.listen(orderChangeStatusViewModelProvider, (previous, next) {
      if (previous?.statusStatus != OrderChangeStatusStatus.success &&
          next.statusStatus == OrderChangeStatusStatus.success) {
        context.pop(true);
        AppToast.success(context, title: context.l10n.orderStatusUpdated);
      }
      if (previous?.statusStatus != OrderChangeStatusStatus.failure &&
          next.statusStatus == OrderChangeStatusStatus.failure) {
        AppToast.error(
          context,
          title: context.l10n.errorUpdateStatus('${next.errorMessage}'),
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.order('${widget.orderId}'),
        leading: AppBackButton(),
      ),
      body: _buildBody(state),
      bottomNavigationBar: status == null
          ? null
          : SafeArea(
              child: _updateStatusSection(
                hasShortage,
                status,
                changeStatusVM,
                changeState,
              ),
            ),
    );
  }

  Widget _buildBody(OrderDetailState state) {
    final order = state.orderResponse;

    if (order == null) {
      if (state.loadStatus == OrderDetailLoadStatus.failure) {
        return Center(child: Text(state.error ?? "Can't load this order"));
      }
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // OrderProgressBar(status: order.status),
            const SizedBox(height: 16),
            _deliveryInfoSection(order),
            const SizedBox(height: 16),
            _itemsSection(order.items),
            const SizedBox(height: 16),
            _voucherSection(order.userOrderVoucher, order.deliveryVoucher),
            const SizedBox(height: 16),
            _priceAndDiscountSection(order),
            const SizedBox(height: 16),
            _paymentInfoSection(order.paymentDto),

            // if (order.status == OrderStatus.PENDING) ...[
            //   const SizedBox(height: 24),
            //   // _cancelOrderSection(order.status, cancelState),
            // ],
          ],
        ),
      ),
    );
  }

  Widget _deliveryInfoSection(OrderDetailResponse order) {
    return AppSection(
      title: context.l10n.info,
      child: Column(
        children: [
          Text(context.l10n.deliveryTo('${order.address}')),
          const SizedBox(height: 5),
          Text(context.l10n.contactPhone('${order.contactPhone}')),
          const SizedBox(height: 5),
          Text(context.l10n.forText('${order.contactName}')),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _itemsSection(List<Order2ItemDto> items) {
    return AppSection(
      title: context.l10n.items,
      child: Column(
        children: [
          for (Order2ItemDto i in items)
            ShadItem.outline(
              media: ShadItemMedia.image(src: i.thumbnailUrl),
              title: Text(i.name),
              description: Row(
                children: [
                  for (final opt in i.optionItemNames)
                    ShadBadge(child: Text(opt ?? "")),
                  Text(
                    "${i.size}${i.additionPrice != Decimal.zero ? ' + ${i.additionPrice}' : ''}",
                  ),
                ],
              ),
              actions: Text(CurrencyFormatter.format(i.subTotal)),
            ),
        ],
      ),
    );
  }

  Widget _voucherSection(
    VoucherResponse? orderVoucher,
    VoucherResponse? deliveryVoucher,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildVoucherSlot(
          orderVoucher,
          Icons.shopping_bag_outlined,
          "No order voucher",
        ),
        _buildVoucherSlot(
          deliveryVoucher,
          Icons.local_shipping_outlined,
          "No delivery voucher",
        ),
      ],
    );
  }

  Widget _buildVoucherSlot(
    VoucherResponse? voucher,
    IconData icon,
    String emptyText,
  ) {
    if (voucher == null) {
      return ShadItem.muted(media: Icon(icon), title: Text(emptyText));
    }

    return ShadItem.outline(
      media: Icon(icon),
      title: Text(voucher.voucherName),
    );
  }

  Widget _priceAndDiscountSection(OrderDetailResponse order) {
    return AppSection(
      title: context.l10n.pricing,
      child: Column(
        children: [
          Text(context.l10n.total('${CurrencyFormatter.format(order.priceBeforeDiscount)}')),
          const SizedBox(height: 5),
          if (order.orderDiscount > Decimal.zero)
            Text(
              context.l10n.orderDiscount('${CurrencyFormatter.format(order.orderDiscount)}'),
            ),
          const SizedBox(height: 5),
          Text(context.l10n.deliveryFee('${CurrencyFormatter.format(order.deliveryFee)}')),
          const SizedBox(height: 5),
          if (order.deliveryDiscount > Decimal.zero)
            Text(
              context.l10n.deliveryDiscount('${CurrencyFormatter.format(order.deliveryDiscount)}'),
            ),
          const SizedBox(height: 5),

          AppSeparator(direction: SeparatorDirection.horizontal),

          Text(context.l10n.finalPrice('${order.finalPrice}')),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _paymentInfoSection(PaymentDto payment) {
    return AppSection(
      title: context.l10n.payment,
      child: Row(
        children: [
          Text(context.l10n.paymentMethod('${payment.paymentMethod.name}')),
          Text(context.l10n.status2('${payment.paymentStatus.name}')),
        ],
      ),
    );
  }

  Widget _updateStatusSection(
    bool hasShortage,
    OrderStatus status,
    OrderChangeStatusViewModel changeStatusVM,
    OrderChangeStatusState changeState,
  ) {
    final isLoading =
        changeState.statusStatus == OrderChangeStatusStatus.submitting;

    // any item with a failed stock check blocks "Prepare"
    // final hasShortage = order.items.any(
    //   (item) => item.itemStock?.enoughIngredient == false,
    // );

    Widget action(
      String label,
      AppButtonVariant variant,
      OrderStatus next, {
      bool enabled = true,
    }) {
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: AppButton(
            enable: !isLoading && enabled,
            variant: variant,
            onPressed: () =>
                changeStatusVM.changeStatus(id: widget.orderId, status: next),
            child: Text(label),
          ),
        ),
      );
    }

    return switch (status) {
      OrderStatus.PENDING => Row(
        children: [
          action("Reject", AppButtonVariant.destructive, OrderStatus.REJECTED),
          action(
            "Prepare",
            AppButtonVariant.primary,
            OrderStatus.PREPARING,
            enabled: !hasShortage,
          ),
        ],
      ),
      OrderStatus.PREPARING => Row(
        children: [
          action("Delivery", AppButtonVariant.primary, OrderStatus.DELIVERING),
        ],
      ),
      OrderStatus.DELIVERING => Row(
        children: [
          action(
            "Delivery failed",
            AppButtonVariant.destructive,
            OrderStatus.DELIVERY_FAILED,
          ),
          action(
            "Delivery success",
            AppButtonVariant.primary,
            OrderStatus.COMPLETED,
          ),
        ],
      ),
      _ => const SizedBox.shrink(),
    };
  }
}
