import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/payment_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_change_status_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_detail_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_change_status_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_status_label.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_info_row.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_label_value_row.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/order_progress_bar.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

String _shortId(String id) =>
    id.length <= 8 ? id.toUpperCase() : id.substring(0, 8).toUpperCase();

class StaffOrderDetailPage extends ConsumerStatefulWidget {
  const StaffOrderDetailPage({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<StaffOrderDetailPage> createState() =>
      _StaffOrderDetailPageState();
}

class _StaffOrderDetailPageState extends ConsumerState<StaffOrderDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  void _load() {
    if (!mounted) return;
    ref
        .read(orderDetailViewModelProvider.notifier)
        .getStaffOrderDetail(id: widget.orderId);
  }

  Future<void> _changeStatus(OrderStatus next) async {
    final l10n = context.l10n;
    final confirmTitle = switch (next) {
      OrderStatus.REJECTED => l10n.staff_confirm_reject_title,
      OrderStatus.DELIVERY_FAILED => l10n.staff_confirm_delivery_failed_title,
      OrderStatus.COMPLETED => l10n.staff_confirm_delivery_success_title,
      _ => null,
    };

    if (confirmTitle != null) {
      final confirmed = await AppDialog.show<bool>(
        context: context,
        builder: (_) => _ConfirmDialog(
          title: confirmTitle,
          isDestructive: next != OrderStatus.COMPLETED,
        ),
      );
      if (!mounted || confirmed != true) return;
    }

    ref
        .read(orderChangeStatusViewModelProvider.notifier)
        .changeStatus(id: widget.orderId, status: next);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderDetailViewModelProvider);
    final changeState = ref.watch(orderChangeStatusViewModelProvider);
    final order = state.orderResponse;

    // any item with a failed stock check blocks "Prepare"
    final hasShortage =
        order?.items.any((item) => item.itemStock?.enoughIngredient == false) ??
        false;

    ref.listen(orderChangeStatusViewModelProvider, (previous, next) {
      if (previous?.statusStatus != OrderChangeStatusStatus.success &&
          next.statusStatus == OrderChangeStatusStatus.success) {
        context.pop(true);
        AppToast.success(context, title: context.l10n.orderStatusUpdated);
      }
      if (previous?.statusStatus != OrderChangeStatusStatus.failure &&
          next.statusStatus == OrderChangeStatusStatus.failure) {
        AppToast.error(context, title: context.l10n.staff_status_update_failed);
        // the order may have changed on the server, so fetch it again
        _load();
      }
    });

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.order('#${_shortId(widget.orderId)}'),
        leading: const AppBackButton(),
      ),
      body: _buildBody(state),
      bottomNavigationBar: order == null
          ? null
          : SafeArea(
              child: _StatusActions(
                status: order.status,
                hasShortage: hasShortage,
                isSubmitting:
                    changeState.statusStatus ==
                    OrderChangeStatusStatus.submitting,
                onSelected: _changeStatus,
              ),
            ),
    );
  }

  Widget _buildBody(OrderDetailState state) {
    final order = state.orderResponse;

    if (order == null) {
      if (state.loadStatus == OrderDetailLoadStatus.failure) {
        return _LoadFailure(onRetry: _load);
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
            _StatusHeader(order: order),
            _DeliveryInfoSection(order: order),
            _ItemsSection(items: order.items),
            _VoucherSection(
              orderVoucher: order.userOrderVoucher,
              deliveryVoucher: order.deliveryVoucher,
            ),
            _PriceSection(order: order),
            _PaymentSection(payment: order.paymentDto),
          ],
        ),
      ),
    );
  }
}

class _LoadFailure extends StatelessWidget {
  const _LoadFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Text(
              context.l10n.order_detail_load_failed,
              textAlign: TextAlign.center,
            ),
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

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({required this.title, required this.isDestructive});

  final String title;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    return ShadDialog.alert(
      title: Text(title),
      description: Text(context.l10n.staff_confirm_description),
      actions: [
        AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        AppButton(
          variant: isDestructive
              ? AppButtonVariant.destructive
              : AppButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.confirm),
        ),
      ],
    );
  }
}

class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.order});

  final OrderDetailResponse order;

  static final _dateFormat = DateFormat('dd/MM/yyyy · HH:mm');

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;
    final colors = order.status.colors(theme.colorScheme);
    final failure = switch (order.status) {
      OrderStatus.CANCELLED => l10n.staff_failure_cancelled,
      OrderStatus.REJECTED => l10n.staff_failure_rejected,
      OrderStatus.DELIVERY_FAILED => l10n.staff_failure_delivery_failed,
      _ => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            ShadBadge(
              backgroundColor: colors.background,
              hoverBackgroundColor: colors.background,
              foregroundColor: colors.foreground,
              child: Text(order.status.label(l10n)),
            ),
            Text(
              _dateFormat.format(order.createdAt.toLocal()),
              style: theme.textTheme.muted,
            ),
          ],
        ),
        if (failure != null)
          Text(failure, style: theme.textTheme.muted)
        else
          OrderProgressBar(status: order.status),
      ],
    );
  }
}

class _DeliveryInfoSection extends StatelessWidget {
  const _DeliveryInfoSection({required this.order});

  final OrderDetailResponse order;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final valueStyle = ShadTheme.of(context).textTheme.large;
    final address = order.address?.trim() ?? '';
    // 0 means the backend did not send a distance
    final distance = order.km == 0
        ? null
        : l10n.preview_distance(NumberFormat('0.#').format(order.km));

    return AppSection(
      title: l10n.info,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          AppInfoRow(
            icon: LucideIcons.user,
            label: l10n.od_contact,
            value: order.contactName,
            valueStyle: valueStyle,
          ),
          const AppSeparator(direction: SeparatorDirection.horizontal),
          AppInfoRow(
            icon: LucideIcons.phone,
            label: l10n.od_phone,
            value: order.contactPhone,
            valueStyle: valueStyle,
            trailing: _CopyButton(text: order.contactPhone),
          ),
          const AppSeparator(direction: SeparatorDirection.horizontal),
          AppInfoRow(
            icon: LucideIcons.mapPin,
            label: distance == null
                ? l10n.od_address
                : '${l10n.od_address} · $distance',
            value: address.isEmpty ? '—' : address,
            valueStyle: valueStyle,
            trailing: address.isEmpty ? null : _CopyButton(text: address),
          ),
        ],
      ),
    );
  }
}

class _CopyButton extends StatelessWidget {
  const _CopyButton({required this.text});

  final String text;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    AppToast.success(context, title: context.l10n.staff_copied);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.staff_copy,
      button: true,
      child: ShadIconButton.outline(
        icon: const Icon(LucideIcons.copy, size: 16),
        onPressed: () => _copy(context),
      ),
    );
  }
}

class _ItemsSection extends StatelessWidget {
  const _ItemsSection({required this.items});

  final List<Order2ItemDto> items;

  @override
  Widget build(BuildContext context) {
    return AppSection(
      title: context.l10n.items,
      child: Column(
        spacing: 8,
        children: [for (final item in items) _OrderItemTile(item: item)],
      ),
    );
  }
}

class _OrderItemTile extends StatelessWidget {
  const _OrderItemTile({required this.item});

  final Order2ItemDto item;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final note = item.note?.trim() ?? '';
    final stock = item.itemStock;
    final missing = stock?.missingIngredients.nonNulls.join(', ') ?? '';
    final size = item.additionPrice == Decimal.zero
        ? item.size
        : '${item.size} + ${CurrencyFormatter.format(item.additionPrice)}';

    return ShadItem.outline(
      media: ShadItemMedia.image(src: item.thumbnailUrl),
      title: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '${item.quantity}×  ', style: theme.textTheme.h4),
            TextSpan(text: item.name),
          ],
        ),
      ),
      description: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(size),
          if (item.optionItemNames.isNotEmpty)
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final option in item.optionItemNames)
                  ShadBadge.secondary(child: Text(option)),
              ],
            ),
          if (note.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.warning,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                context.l10n.staff_item_note(note),
                style: theme.textTheme.small.copyWith(
                  color: theme.colorScheme.warningForeground,
                ),
              ),
            ),
          if (stock?.enoughIngredient == false)
            Text(
              missing.isEmpty
                  ? context.l10n.staff_not_enough_ingredients
                  : context.l10n.staff_missing_ingredients(missing),
              style: theme.textTheme.small.copyWith(
                color: theme.colorScheme.destructive,
              ),
            ),
          Text(CurrencyFormatter.format(item.subTotal)),
        ],
      ),
    );
  }
}

class _VoucherSection extends StatelessWidget {
  const _VoucherSection({
    required this.orderVoucher,
    required this.deliveryVoucher,
  });

  final VoucherResponse? orderVoucher;
  final VoucherResponse? deliveryVoucher;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        _VoucherSlot(
          voucher: orderVoucher,
          icon: LucideIcons.shoppingBag,
          emptyText: context.l10n.staff_no_order_voucher,
        ),
        _VoucherSlot(
          voucher: deliveryVoucher,
          icon: LucideIcons.truck,
          emptyText: context.l10n.staff_no_delivery_voucher,
        ),
      ],
    );
  }
}

class _VoucherSlot extends StatelessWidget {
  const _VoucherSlot({
    required this.voucher,
    required this.icon,
    required this.emptyText,
  });

  final VoucherResponse? voucher;
  final IconData icon;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    final voucher = this.voucher;

    if (voucher == null) {
      return ShadItem.muted(media: Icon(icon), title: Text(emptyText));
    }

    return ShadItem.outline(
      media: Icon(icon),
      title: Text(voucher.voucherName),
    );
  }
}

class _PriceSection extends StatelessWidget {
  const _PriceSection({required this.order});

  final OrderDetailResponse order;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totalDiscount = order.orderDiscount + order.deliveryDiscount;
    String money(Decimal value) => CurrencyFormatter.format(value);

    return AppSection(
      title: l10n.pricing,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          AppLabelValueRow.text(
            label: l10n.od_subtotal,
            value: money(order.priceBeforeDiscount),
          ),
          AppLabelValueRow.text(
            label: l10n.od_delivery_fee,
            value: money(order.deliveryFee),
          ),
          if (order.orderDiscount > Decimal.zero)
            AppLabelValueRow.text(
              label: l10n.od_order_discount,
              value: '-${money(order.orderDiscount)}',
            ),
          if (order.deliveryDiscount > Decimal.zero)
            AppLabelValueRow.text(
              label: l10n.od_delivery_discount,
              value: '-${money(order.deliveryDiscount)}',
            ),
          const AppSeparator(direction: SeparatorDirection.horizontal),
          if (totalDiscount > Decimal.zero)
            AppLabelValueRow.text(
              label: l10n.staff_total_discount,
              value: '-${money(totalDiscount)}',
            ),
          _TotalRow(
            total: money(order.finalPrice),
            original: totalDiscount > Decimal.zero
                ? money(order.priceBeforeDiscount + order.deliveryFee)
                : null,
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.total, this.original});

  final String total;

  /// Price before discounts, struck through. Null when nothing was taken off.
  final String? original;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Row(
      spacing: 12,
      children: [
        Text(context.l10n.od_total, style: theme.textTheme.large),
        // wraps under itself when both prices don't fit on one line
        Expanded(
          child: Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              if (original != null)
                Text(
                  original!,
                  style: theme.textTheme.muted.copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              Text(
                total,
                style: theme.textTheme.h4.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PaymentSection extends StatelessWidget {
  const _PaymentSection({required this.payment});

  final PaymentDto payment;

  static final _dateFormat = DateFormat('dd/MM/yyyy · HH:mm');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = ShadTheme.of(context).colorScheme;
    // an unknown value hides the row instead of showing backend text
    final refund = RefundStatus.values.asNameMap()[payment.refundStatus];
    final (background, foreground) = switch (payment.paymentStatus) {
      PaymentStatus.PENDING => (scheme.warning, scheme.warningForeground),
      PaymentStatus.COMPLETED => (scheme.positive, scheme.positiveForeground),
      PaymentStatus.CANCELLED || PaymentStatus.FAILED => (
        scheme.destructive,
        scheme.destructiveForeground,
      ),
    };

    return AppSection(
      title: l10n.payment,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          AppLabelValueRow.text(
            label: l10n.od_payment_method,
            value: payment.paymentMethod.label(l10n),
          ),
          AppLabelValueRow(
            label: l10n.od_payment_status,
            value: ShadBadge(
              backgroundColor: background,
              hoverBackgroundColor: background,
              foregroundColor: foreground,
              child: Text(payment.paymentStatus.label(l10n)),
            ),
          ),
          if (refund != null)
            AppLabelValueRow.text(
              label: l10n.staff_refund,
              value: refund.label(l10n),
            ),
          AppLabelValueRow.text(
            label: l10n.staff_payment_updated,
            value: _dateFormat.format(payment.updatedAt.toLocal()),
          ),
        ],
      ),
    );
  }
}

class _StatusActions extends StatelessWidget {
  const _StatusActions({
    required this.status,
    required this.hasShortage,
    required this.isSubmitting,
    required this.onSelected,
  });

  final OrderStatus status;
  final bool hasShortage;
  final bool isSubmitting;
  final ValueChanged<OrderStatus> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    Widget action(
      String label,
      AppButtonVariant variant,
      OrderStatus next, {
      bool enabled = true,
    }) {
      return Expanded(
        child: AppButton(
          enable: !isSubmitting && enabled,
          variant: variant,
          onPressed: () => onSelected(next),
          child: Text(label),
        ),
      );
    }

    final actions = switch (status) {
      OrderStatus.PENDING => [
        action(
          l10n.staff_action_reject,
          AppButtonVariant.destructive,
          OrderStatus.REJECTED,
        ),
        action(
          l10n.staff_action_prepare,
          AppButtonVariant.primary,
          OrderStatus.PREPARING,
          enabled: !hasShortage,
        ),
      ],
      OrderStatus.PREPARING => [
        action(
          l10n.staff_action_deliver,
          AppButtonVariant.primary,
          OrderStatus.DELIVERING,
        ),
      ],
      OrderStatus.DELIVERING => [
        action(
          l10n.staff_action_delivery_failed,
          AppButtonVariant.destructive,
          OrderStatus.DELIVERY_FAILED,
        ),
        action(
          l10n.staff_action_delivery_success,
          AppButtonVariant.primary,
          OrderStatus.COMPLETED,
        ),
      ],
      OrderStatus.COMPLETED ||
      OrderStatus.CANCELLED ||
      OrderStatus.REJECTED ||
      OrderStatus.DELIVERY_FAILED => const <Widget>[],
    };

    if (actions.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          if (status == OrderStatus.PENDING && hasShortage)
            Text(
              l10n.staff_shortage_warning,
              textAlign: TextAlign.center,
              style: theme.textTheme.small.copyWith(
                color: theme.colorScheme.destructive,
              ),
            ),
          Row(spacing: 8, children: actions),
        ],
      ),
    );
  }
}
