import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/payment_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_cancel_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_detail_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_cancel_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_progress_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_cart_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class OrderDetailPage extends ConsumerStatefulWidget {
  const OrderDetailPage({super.key, required this.orderId});

  final String orderId;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderDetailPageState();
}

class _OrderDetailPageState extends ConsumerState<OrderDetailPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  String _vnd(Decimal? v) => v == null
      ? '—'
      : '${NumberFormat.decimalPattern('vi').format(v.toDouble())}đ';

  String _date(DateTime? d) =>
      d == null ? '--/--' : "${DateFormat('dd/MM/yyyy · HH:mm')}";

  bool _hasReviewed = false;
  @override
  void initState() {
    Future.microtask(() {
      ref
          .read(orderDetailViewModelProvider.notifier)
          .getMyOrderDetail(id: widget.orderId);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderDetailViewModelProvider);
    final vm = ref.read(orderDetailViewModelProvider.notifier);
    final cancelState = ref.watch(orderCancelViewModelProvider);

    ref.listen(orderCancelViewModelProvider, (previous, next) {
      if (previous?.cancelStatus != OrderCancelStatus.success &&
          next.cancelStatus == OrderCancelStatus.success) {
        AppToast.success(context, title: "Order successfully cancelled");
        ref
            .read(orderDetailViewModelProvider.notifier)
            .getMyOrderDetail(id: widget.orderId);
      }
      if (previous?.cancelStatus != OrderCancelStatus.failure &&
          next.cancelStatus == OrderCancelStatus.failure) {
        AppToast.error(
          context,
          title: "Could not cancel order",
          description: next.errorMessage,
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(
        title: "Order ${widget.orderId}",
        leading: AppBackButton(),
      ),
      body: _buildBody(state, cancelState),
    );
  }

  Widget _buildBody(OrderDetailState state, OrderCancelState cancelState) {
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
            OrderProgressBar(status: order.status),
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
            if (order.status == OrderStatus.PENDING) ...[
              const SizedBox(height: 24),
              _cancelOrderSection(order.status, cancelState),
            ],
            if (order.status == OrderStatus.COMPLETED) ...[
              const SizedBox(height: 24),
              _buildAfterCompletedOrderSection(order.items),
            ],
          ],
        ),
      ),
    );
  }

  Widget _deliveryInfoSection(OrderDetailResponse order) {
    return AppSection(
      title: "Info",
      child: Column(
        children: [
          Text("Delivery to: ${order.address}"),
          const SizedBox(height: 5),
          Text("Contact phone: ${order.contactPhone}"),
          const SizedBox(height: 5),
          Text("For: ${order.contactName}"),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _itemsSection(List<Order2ItemDto> items) {
    return AppSection(
      title: "Items",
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
              actions: Text(_vnd(i.subTotal)),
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
      title: "Pricing:",
      child: Column(
        children: [
          Text("Total: ${_vnd(order.priceBeforeDiscount)}"),
          const SizedBox(height: 5),
          if (order.orderDiscount > Decimal.zero)
            Text("Order Discount: ${_vnd(order.orderDiscount)}"),
          const SizedBox(height: 5),
          Text("Delivery Fee: ${_vnd(order.deliveryFee)}"),
          const SizedBox(height: 5),
          if (order.deliveryDiscount > Decimal.zero)
            Text("Delivery Discount: ${_vnd(order.deliveryDiscount)}"),
          const SizedBox(height: 5),

          AppSeparator(direction: SeparatorDirection.horizontal),

          Text("Final price: ${order.finalPrice}"),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _paymentInfoSection(PaymentDto payment) {
    return AppSection(
      title: "Payment",
      child: Row(
        children: [
          Text("Payment Method: ${payment.paymentMethod.name}"),
          Text("Status: ${payment.paymentStatus.name}"),
        ],
      ),
    );
  }

  Widget _cancelOrderSection(OrderStatus status, OrderCancelState cancelState) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AppButton(
          variant: AppButtonVariant.destructive,
          onPressed: () {
            _confirmCancel();
          },
          enable: cancelState.cancelStatus != OrderCancelStatus.submitting,
          child: cancelState.cancelStatus == OrderCancelStatus.submitting
              ? CircularProgressIndicator()
              : Text("Cancel Order"),
        ),
      ],
    );
  }

  Widget _buildAfterCompletedOrderSection(List<Order2ItemDto> orderItems) {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () {},
            child: Text(l10n.order_complaint),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () {
              _openReview(orderItems);
            },
            child: Text(l10n.order_review),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmCancel() async {
    final confirmed = await AppDialog.show<bool>(
      context: context,
      builder: (dialogContext) => ShadDialog.alert(
        title: const Text("Are you sure you want to cancel this order?"),
        description: const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            "This action can not be undone. Your order will be cancelled.",
          ),
        ),
        actions: [
          AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text("Keep order"),
          ),
          AppButton(
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text("Cancel order"),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return; // dismissed or "Keep order"

    await ref
        .read(orderCancelViewModelProvider.notifier)
        .cancelOrder(id: widget.orderId);
  }

  Future<void> _openReview(List<Order2ItemDto> orderItems) async {
    final reviewed = await context.push<bool>(
      '/post-review',
      extra: orderItems,
    );

    if (!mounted || reviewed != true) return;

    setState(() {
      _hasReviewed = true;
    });
  }
}
