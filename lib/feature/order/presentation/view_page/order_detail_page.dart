import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/payment_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_cancel_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_detail_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_cancel_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_status_label.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_progress_bar.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Content stays readable on tablets and web instead of stretching.
const double _kMaxContentWidth = 560;

String _shortId(String id) =>
    id.length <= 8 ? id.toUpperCase() : id.substring(0, 8).toUpperCase();

class OrderDetailPage extends ConsumerStatefulWidget {
  const OrderDetailPage({super.key, required this.orderId});

  final String orderId;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderDetailPageState();
}

class _OrderDetailPageState extends ConsumerState<OrderDetailPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  bool _hasReviewed = false;

  @override
  void initState() {
    Future.microtask(_load);
    super.initState();
  }

  void _load() {
    ref
        .read(orderDetailViewModelProvider.notifier)
        .getMyOrderDetail(id: widget.orderId);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderDetailViewModelProvider);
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

    final order = state.orderResponse;

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.order('#${_shortId(widget.orderId)}'),
        leading: AppBackButton(),
      ),
      body: _buildBody(state, cancelState),
      bottomNavigationBar: order == null
          ? null
          : _buildActionBar(order, cancelState),
    );
  }

  Widget _buildBody(OrderDetailState state, OrderCancelState cancelState) {
    final order = state.orderResponse;

    if (order == null) {
      if (state.loadStatus == OrderDetailLoadStatus.failure) {
        return _DetailError(onRetry: _load);
      }
      return const _DetailSkeleton();
    }

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StatusHeader(order: order),
                const SizedBox(height: 32),
                _itemsSection(order.items),
                const SizedBox(height: 32),
                _summarySection(order),
                if (order.userOrderVoucher != null ||
                    order.deliveryVoucher != null) ...[
                  const SizedBox(height: 32),
                  _voucherSection(
                    order.userOrderVoucher,
                    order.deliveryVoucher,
                  ),
                ],
                const SizedBox(height: 32),
                _deliveryAndPaymentSection(order),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Pinned so the one action that matters is always reachable.
  Widget? _buildActionBar(
    OrderDetailResponse order,
    OrderCancelState cancelState,
  ) {
    final Widget button;
    if (order.status == OrderStatus.PENDING) {
      button = _cancelButton(cancelState);
    } else if (order.status == OrderStatus.COMPLETED) {
      button = AppButton(
        variant: AppButtonVariant.primary,
        onPressed: () => _openReview(order.items),
        child: Text(l10n.order_review),
      );
    } else {
      return null;
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppSeparator(
            direction: SeparatorDirection.horizontal,
            margin: EdgeInsets.zero,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
              child: SizedBox(width: double.infinity, child: button),
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemsSection(List<Order2ItemDto> items) {
    return _Section(
      title: l10n.items,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              const AppSeparator(
                direction: SeparatorDirection.horizontal,
                margin: EdgeInsets.symmetric(vertical: 12),
              ),
            _OrderItemRow(item: items[i]),
          ],
        ],
      ),
    );
  }

  Widget _summarySection(OrderDetailResponse order) {
    final theme = ShadTheme.of(context);

    return _Section(
      title: l10n.od_summary,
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
            ),
          _PriceRow(
            label: l10n.od_delivery_fee,
            value: CurrencyFormatter.format(order.deliveryFee),
          ),
          if (order.deliveryDiscount > Decimal.zero)
            _PriceRow(
              label: l10n.od_delivery_discount,
              value: '-${CurrencyFormatter.format(order.deliveryDiscount)}',
            ),
          const AppSeparator(
            direction: SeparatorDirection.horizontal,
            margin: EdgeInsets.symmetric(vertical: 4),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Text(
                  l10n.od_total,
                  style: theme.textTheme.p.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                CurrencyFormatter.format(order.finalPrice),
                style: theme.textTheme.large.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _voucherSection(
    VoucherResponse? orderVoucher,
    VoucherResponse? deliveryVoucher,
  ) {
    return _Section(
      title: l10n.od_vouchers,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (orderVoucher != null)
            _InfoRow(
              icon: LucideIcons.shoppingBag,
              value: orderVoucher.voucherName,
            ),
          if (deliveryVoucher != null)
            _InfoRow(
              icon: LucideIcons.truck,
              value: deliveryVoucher.voucherName,
            ),
        ],
      ),
    );
  }

  Widget _deliveryAndPaymentSection(OrderDetailResponse order) {
    final address = order.address?.trim();

    return _Section(
      title: l10n.od_delivery_and_payment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (address != null && address.isNotEmpty)
            _InfoRow(
              icon: LucideIcons.mapPin,
              label: l10n.od_address,
              value: address,
            ),
          _InfoRow(
            icon: LucideIcons.phone,
            label: l10n.od_phone,
            value: order.contactPhone,
          ),
          _InfoRow(
            icon: LucideIcons.user,
            label: l10n.od_contact,
            value: order.contactName,
          ),
          const AppSeparator(
            direction: SeparatorDirection.horizontal,
            margin: EdgeInsets.symmetric(vertical: 4),
          ),
          _paymentRows(order.paymentDto),
        ],
      ),
    );
  }

  Widget _paymentRows(PaymentDto payment) {
    final theme = ShadTheme.of(context);
    final statusText = switch (payment.paymentStatus) {
      PaymentStatus.PENDING => l10n.od_pay_pending,
      PaymentStatus.COMPLETED => l10n.od_pay_completed,
      PaymentStatus.CANCELLED => l10n.od_pay_cancelled,
    };
    final methodText = switch (payment.paymentMethod) {
      PaymentMethod.COD => 'COD',
      PaymentMethod.VN_PAY => 'VN PAY',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        _PriceRow(label: l10n.od_payment_method, value: methodText),
        Row(
          children: [
            Expanded(
              child: Text(l10n.od_payment_status, style: theme.textTheme.muted),
            ),
            switch (payment.paymentStatus) {
              PaymentStatus.COMPLETED => ShadBadge(
                backgroundColor: theme.colorScheme.positive,
                hoverBackgroundColor: theme.colorScheme.positive,
                foregroundColor: theme.colorScheme.positiveForeground,
                child: Text(statusText),
              ),
              PaymentStatus.CANCELLED => ShadBadge.destructive(
                child: Text(statusText),
              ),
              PaymentStatus.PENDING => ShadBadge(
                backgroundColor: theme.colorScheme.warning,
                hoverBackgroundColor: theme.colorScheme.warning,
                foregroundColor: theme.colorScheme.warningForeground,
                child: Text(statusText),
              ),
            },
          ],
        ),
      ],
    );
  }

  Widget _cancelButton(OrderCancelState cancelState) {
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

  Future<void> _confirmCancel() async {
    final confirmed = await AppDialog.show<bool>(
      context: context,
      builder: (dialogContext) => ShadDialog.alert(
        title: Text(context.l10n.areYouSureYou),
        description: Padding(
          padding: const EdgeInsets.only(bottom: 8),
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

/// Status as the page title, then date and size of the order, then progress.
class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.order});

  final OrderDetailResponse order;

  static final _dateFormat = DateFormat('dd/MM/yyyy · HH:mm');

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;
    final failure = order.status.failureDescription(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          order.status.label(l10n),
          style: theme.textTheme.h3.copyWith(
            color: failure == null ? null : theme.colorScheme.destructive,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${_dateFormat.format(order.createdAt.toLocal())}'
          ' · ${l10n.order_item_count(order.totalItemCount)}',
          style: theme.textTheme.muted,
        ),
        if (failure != null) ...[
          const SizedBox(height: 12),
          Text(failure, style: theme.textTheme.p),
        ] else ...[
          const SizedBox(height: 24),
          OrderProgressBar(status: order.status),
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

class _OrderItemRow extends StatelessWidget {
  const _OrderItemRow({required this.item});

  final Order2ItemDto item;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final note = item.note?.trim();
    final options = [
      for (final o in item.optionItemNames)
        if (o.isNotEmpty) o,
    ];
    final hasSurcharge = item.additionPrice != Decimal.zero;
    final sizeText = hasSurcharge
        ? '${item.size} (+${CurrencyFormatter.format(item.additionPrice)})'
        : item.size;

    return Row(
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
                style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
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
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              CurrencyFormatter.format(item.subTotal),
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text('x${item.quantity}', style: theme.textTheme.muted),
          ],
        ),
      ],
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
                errorBuilder: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.value, this.label});

  final IconData icon;
  final String? label;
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
              if (label != null) Text(label!, style: theme.textTheme.muted),
              Text(value, style: theme.textTheme.p),
            ],
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Row(
      children: [
        Expanded(child: Text(label, style: theme.textTheme.muted)),
        const SizedBox(width: 12),
        Text(value, style: theme.textTheme.p),
      ],
    );
  }
}

class _DetailError extends StatelessWidget {
  const _DetailError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              LucideIcons.circleAlert,
              size: 32,
              color: theme.colorScheme.mutedForeground,
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.order_detail_load_failed,
              textAlign: TextAlign.center,
              style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            AppButton(
              variant: AppButtonVariant.outline,
              onPressed: onRetry,
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSkeleton extends StatelessWidget {
  const _DetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
          child: const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SkeletonBar(width: 160, height: 28),
                SizedBox(height: 8),
                _SkeletonBar(width: 200, height: 14),
                SizedBox(height: 32),
                _SkeletonBar(width: double.infinity, height: 64),
                SizedBox(height: 12),
                _SkeletonBar(width: double.infinity, height: 64),
                SizedBox(height: 32),
                _SkeletonBar(width: double.infinity, height: 96),
              ],
            ),
          ),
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
        borderRadius: BorderRadius.circular(6),
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}
