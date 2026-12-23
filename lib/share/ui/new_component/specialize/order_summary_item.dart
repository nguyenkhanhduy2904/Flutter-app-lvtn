import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_status_label.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
// import your OrderSummaryResponse, OrderStatus files

class OrderSummaryItem extends StatelessWidget {
  const OrderSummaryItem({super.key, required this.order, this.onTap});

  final OrderSummaryResponse order;
  final VoidCallback? onTap;

  static final _dateFormat = DateFormat('dd/MM/yyyy · HH:mm');
  static final _priceFormat = NumberFormat.decimalPattern('vi_VN');

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ShadCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${_shortId(order.orderId)}',
                      style: theme.textTheme.large,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _statusBadge(order.status, theme.colorScheme),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _dateFormat.format(order.createdAt.toLocal()),
                style: theme.textTheme.muted,
              ),
              const SizedBox(height: 12),
              const ShadSeparator.horizontal(margin: EdgeInsets.zero),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.paymentMethod.name,
                          style: theme.textTheme.small,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          order.paymentStatus.name,
                          style: theme.textTheme.muted,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${_priceFormat.format(order.finalPrice.toDouble())} ₫',
                    style: theme.textTheme.large.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(OrderStatus status, ShadColorScheme scheme) {
    // No default branch: a new OrderStatus gives a compile error here.
    final label = switch (status) {
      OrderStatus.PENDING => 'Pending',
      OrderStatus.PREPARING => 'Preparing',
      OrderStatus.DELIVERING => 'Delivering',
      OrderStatus.COMPLETED => 'Completed',
      OrderStatus.CANCELLED => 'Cancelled',
      OrderStatus.REJECTED => 'Rejected',
      OrderStatus.DELIVERY_FAILED => 'Delivery failed',
    };
    final colors = status.colors(scheme);

    return ShadBadge(
      backgroundColor: colors.background,
      hoverBackgroundColor: colors.background,
      foregroundColor: colors.foreground,
      child: Text(label),
    );
  }

  String _shortId(String id) =>
      id.length <= 8 ? id.toUpperCase() : id.substring(0, 8).toUpperCase();

  // String _humanize(String name) {
  //   final spaced = name.replaceAllMapped(
  //     RegExp(r'(?<=[a-z])(?=[A-Z])'),
  //     (_) => ' ',
  //   );
  //   final lower = spaced.toLowerCase();
  //   return lower[0].toUpperCase() + lower.substring(1);
  // }
}
