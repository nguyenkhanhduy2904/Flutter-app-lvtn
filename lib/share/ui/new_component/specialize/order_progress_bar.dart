import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
// import OrderStatus

class OrderProgressBar extends StatelessWidget {
  const OrderProgressBar({super.key, required this.status});

  final OrderStatus status;

  static const _steps = <({String label, IconData icon})>[
    (label: 'Placed', icon: LucideIcons.receipt),
    (label: 'Preparing', icon: LucideIcons.chefHat),
    (label: 'Delivering', icon: LucideIcons.bike),
    (label: 'Delivered', icon: LucideIcons.packageCheck),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // No default branch: a new OrderStatus gives a compile error here.
    final current = switch (status) {
      OrderStatus.PENDING => 0,
      OrderStatus.PREPARING => 1,
      OrderStatus.DELIVERING => 2,
      OrderStatus.COMPLETED => 3,
      OrderStatus.CANCELLED ||
      OrderStatus.REJECTED ||
      OrderStatus.DELIVERY_FAILED => -1,
    };

    if (current == -1) return _FailureNotice(status: status);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++)
          Expanded(
            child: _Step(
              icon: _steps[i].icon,
              label: _steps[i].label,
              done: i < current || current == 3, // all done once completed
              active: i == current && current != 3,
              lineBeforeActive: i > 0 && i <= current,
              lineAfterActive: i < current,
              isFirst: i == 0,
              isLast: i == _steps.length - 1,
              theme: theme,
            ),
          ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.icon,
    required this.label,
    required this.done,
    required this.active,
    required this.lineBeforeActive,
    required this.lineAfterActive,
    required this.isFirst,
    required this.isLast,
    required this.theme,
  });

  final IconData icon;
  final String label;
  final bool done, active, lineBeforeActive, lineAfterActive, isFirst, isLast;
  final ShadThemeData theme;

  @override
  Widget build(BuildContext context) {
    final cs = theme.colorScheme;
    final reached = done || active;

    Widget line(bool on, bool visible) => Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 2,
        color: !visible
            ? Colors.transparent
            : on
            ? cs.primary
            : cs.border,
      ),
    );

    return Column(
      children: [
        Row(
          children: [
            line(lineBeforeActive, !isFirst),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: reached ? cs.primary : cs.background,
                border: Border.all(
                  color: reached ? cs.primary : cs.border,
                  width: 2,
                ),
              ),
              child: Icon(
                done ? LucideIcons.check : icon,
                size: 16,
                color: reached ? cs.primaryForeground : cs.mutedForeground,
              ),
            ),
            line(lineAfterActive, !isLast),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: active
              ? theme.textTheme.small.copyWith(fontWeight: FontWeight.w600)
              : theme.textTheme.muted,
        ),
      ],
    );
  }
}

class _FailureNotice extends StatelessWidget {
  const _FailureNotice({required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (title, description) = switch (status) {
      OrderStatus.CANCELLED => ('Order cancelled', 'You cancelled this order.'),
      OrderStatus.REJECTED => (
        'Order rejected',
        'The restaurant could not accept this order.',
      ),
      OrderStatus.DELIVERY_FAILED => (
        'Delivery failed',
        'We could not deliver this order.',
      ),
      _ => ('', ''), // unreachable: only failure statuses get here
    };

    return ShadAlert.destructive(
      icon: const Icon(LucideIcons.circleAlert),
      title: Text(title),
      description: Text(description),
    );
  }
}
