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
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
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
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class OrderDetailPage extends ConsumerStatefulWidget {
  const OrderDetailPage({super.key, required this.orderId});

  final String orderId;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderDetailPageState();
}

class _OrderDetailPageState extends ConsumerState<OrderDetailPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  // String _vnd(Decimal? v) => v == null
  //     ? '—'
  //     : '${NumberFormat.decimalPattern('vi').format(v.toDouble())}đ';

  //use currency formatter instead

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
        AppToast.success(
          context,
          title: context.l10n.orderSuccessfullyCancelled,
        );
        ref
            .read(orderDetailViewModelProvider.notifier)
            .getMyOrderDetail(id: widget.orderId);
      }
      if (previous?.cancelStatus != OrderCancelStatus.failure &&
          next.cancelStatus == OrderCancelStatus.failure) {
        AppToast.error(
          context,
          title: context.l10n.couldNotCancelOrder,
          description: next.errorMessage,
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.order('${widget.orderId}'),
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
          spacing: 16,
          children: [
            OrderProgressBar(status: order.status),
            _itemsSection(order.items),
            _deliveryInfoSection(order),
            if (order.userOrderVoucher != null || order.deliveryVoucher != null)
              _voucherSection(order.userOrderVoucher, order.deliveryVoucher),
            _priceAndDiscountSection(order),
            _paymentInfoSection(order.paymentDto),
            if (order.status == OrderStatus.PENDING)
              _cancelOrderSection(cancelState),
            if (order.status == OrderStatus.COMPLETED)
              _buildAfterCompletedOrderSection(order.items),
          ],
        ),
      ),
    );
  }

  Widget _itemsSection(List<Order2ItemDto> items) {
    return AppSection(
      title: l10n.items,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [for (final i in items) _OrderItemTile(item: i)],
      ),
    );
  }

  Widget _deliveryInfoSection(OrderDetailResponse order) {
    return AppSection(
      title: l10n.info,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          _InfoRow(
            icon: LucideIcons.mapPin,
            label: l10n.od_address,
            value: '${order.address}',
          ),
          _InfoRow(
            icon: LucideIcons.phone,
            label: l10n.od_phone,
            value: '${order.contactPhone}',
          ),
          _InfoRow(
            icon: LucideIcons.user,
            label: l10n.od_contact,
            value: '${order.contactName}',
          ),
        ],
      ),
    );
  }

  Widget _voucherSection(
    VoucherResponse? orderVoucher,
    VoucherResponse? deliveryVoucher,
  ) {
    return AppSection(
      title: l10n.od_vouchers,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          if (orderVoucher != null)
            ShadItem.outline(
              media: const Icon(Icons.shopping_bag_outlined),
              title: Text(orderVoucher.voucherName),
            ),
          if (deliveryVoucher != null)
            ShadItem.outline(
              media: const Icon(Icons.local_shipping_outlined),
              title: Text(deliveryVoucher.voucherName),
            ),
        ],
      ),
    );
  }

  Widget _priceAndDiscountSection(OrderDetailResponse order) {
    final discountColor = Colors.green.shade600;

    return AppSection(
      title: l10n.pricing,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _PriceRow(
            label: l10n.od_subtotal,
            value: CurrencyFormatter.format(order.priceBeforeDiscount),
          ),
          if (order.orderDiscount > Decimal.zero)
            _PriceRow(
              label: l10n.od_order_discount,
              value: '-${CurrencyFormatter.format(order.orderDiscount)}',
              color: discountColor,
            ),
          _PriceRow(
            label: l10n.od_delivery_fee,
            value: CurrencyFormatter.format(order.deliveryFee),
          ),
          if (order.deliveryDiscount > Decimal.zero)
            _PriceRow(
              label: l10n.od_delivery_discount,
              value: '-${CurrencyFormatter.format(order.deliveryDiscount)}',
              color: discountColor,
            ),
          const AppSeparator(direction: SeparatorDirection.horizontal),
          _PriceRow(
            label: l10n.od_total,
            value: CurrencyFormatter.format(order.finalPrice),
            bold: true,
          ),
        ],
      ),
    );
  }

  Widget _paymentInfoSection(PaymentDto payment) {
    final statusText = switch (payment.paymentStatus) {
      PaymentStatus.PENDING => l10n.od_pay_pending,
      PaymentStatus.COMPLETED => l10n.od_pay_completed,
      PaymentStatus.CANCELLED => l10n.od_pay_cancelled,
    };
    final methodText = switch (payment.paymentMethod) {
      PaymentMethod.COD => 'COD',
      PaymentMethod.VN_PAY => 'VN PAY',
    };

    return AppSection(
      title: l10n.payment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _PriceRow(label: l10n.od_payment_method, value: methodText),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.od_payment_status,
                  style: ShadTheme.of(context).textTheme.muted,
                ),
              ),
              payment.paymentStatus == PaymentStatus.COMPLETED
                  ? ShadBadge(child: Text(statusText))
                  : payment.paymentStatus == PaymentStatus.CANCELLED
                  ? ShadBadge.destructive(child: Text(statusText))
                  : ShadBadge.secondary(child: Text(statusText)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cancelOrderSection(OrderCancelState cancelState) {
    final submitting = cancelState.cancelStatus == OrderCancelStatus.submitting;

    return AppButton(
      variant: AppButtonVariant.destructive,
      onPressed: _confirmCancel,
      enable: !submitting,
      child: submitting
          // unsized, the spinner fills the whole button
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(l10n.cancelOrder),
    );
  }

  Widget _buildAfterCompletedOrderSection(List<Order2ItemDto> orderItems) {
    return Row(
      children: [
        // Expanded(
        //   child: AppButton(
        //     variant: AppButtonVariant.outline,
        //     onPressed: () {},
        //     child: Text(l10n.order_complaint),
        //   ),
        // ),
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
        title: Text(context.l10n.areYouSureYou),
        description: Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(context.l10n.thisActionCanNot),
        ),
        actions: [
          AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.keepOrder),
          ),
          AppButton(
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(context.l10n.cancelOrder2),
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

String _cap(String s, {int max = 16}) =>
    s.length <= max ? s : '${s.substring(0, max - 1)}…';

class _OrderItemTile extends StatelessWidget {
  const _OrderItemTile({required this.item});

  final Order2ItemDto item;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final note = item.note?.trim(); // TODO: your real field name
    final options = [
      for (final o in item.optionItemNames)
        if (o != null && o.isNotEmpty) o,
    ];
    final hasSurcharge = item.additionPrice != Decimal.zero;
    final sizeText = hasSurcharge
        ? '${item.size} (+${CurrencyFormatter.format(item.additionPrice)})'
        : item.size;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.border),
        borderRadius: theme.radius,
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Thumb(url: item.thumbnailUrl),
            const SizedBox(width: 12),
            // Expanded is what stops long names and badges overflowing
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.p.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(sizeText, style: theme.textTheme.muted),
                  if (options.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: [
                        for (final o in options)
                          ShadBadge.secondary(
                            child: Text(
                              _cap(o),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                    ),
                  ],
                  if (note != null && note.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          LucideIcons.messageSquare,
                          size: 14,
                          color: theme.colorScheme.mutedForeground,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            note,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.muted.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'x${item.quantity}', // TODO: your real field name
                        style: theme.textTheme.muted,
                      ),
                      const Spacer(),
                      Text(
                        CurrencyFormatter.format(item.subTotal),
                        style: theme.textTheme.small.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final placeholder = ColoredBox(
      color: theme.colorScheme.muted,
      child: Icon(LucideIcons.image, color: theme.colorScheme.mutedForeground),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 64,
        height: 64,
        child: (url == null || url!.isEmpty)
            ? placeholder
            : Image.network(
                url!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => placeholder,
              ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.mutedForeground),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.muted),
              Text(value, style: theme.textTheme.p),
            ],
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.color,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final weight = bold ? FontWeight.w700 : FontWeight.w400;

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: (bold ? theme.textTheme.p : theme.textTheme.muted).copyWith(
              fontWeight: weight,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: theme.textTheme.p.copyWith(fontWeight: weight, color: color),
        ),
      ],
    );
  }
}
