import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class OrderProgressBar extends StatelessWidget {
  const OrderProgressBar({super.key, required this.status});

  final OrderStatus status;

  static const _icons = <IconData>[
    LucideIcons.receipt,
    LucideIcons.chefHat,
    LucideIcons.bike,
    LucideIcons.packageCheck,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;
    final labels = [
      l10n.order_step_placed,
      l10n.order_status_preparing,
      l10n.order_status_delivering,
      l10n.order_step_delivered,
    ];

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

    // failed orders have no progress; the page explains them instead
    if (current == -1) return const SizedBox.shrink();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _icons.length; i++)
          Expanded(
            child: _Step(
              icon: _icons[i],
              label: labels[i],
              done: i < current || current == 3, // all done once completed
              active: i == current && current != 3,
              lineBeforeActive: i > 0 && i <= current,
              lineAfterActive: i < current,
              isFirst: i == 0,
              isLast: i == _icons.length - 1,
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
