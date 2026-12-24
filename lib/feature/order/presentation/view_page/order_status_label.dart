import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Localized, frontend-owned text for [OrderStatus].
extension OrderStatusLabel on OrderStatus {
  // No default branch: a new OrderStatus gives a compile error here.
  String label(AppLocalizations l10n) => switch (this) {
    OrderStatus.PENDING => l10n.order_status_pending,
    OrderStatus.PREPARING => l10n.order_status_preparing,
    OrderStatus.DELIVERING => l10n.order_status_delivering,
    OrderStatus.COMPLETED => l10n.order_status_completed,
    OrderStatus.CANCELLED => l10n.order_status_cancelled,
    OrderStatus.REJECTED => l10n.order_status_rejected,
    OrderStatus.DELIVERY_FAILED => l10n.order_status_delivery_failed,
  };

  /// Explanation shown for statuses that end the order without delivery.
  String? failureDescription(AppLocalizations l10n) => switch (this) {
    OrderStatus.CANCELLED => l10n.order_failure_cancelled,
    OrderStatus.REJECTED => l10n.order_failure_rejected,
    OrderStatus.DELIVERY_FAILED => l10n.order_failure_delivery_failed,
    OrderStatus.PENDING ||
    OrderStatus.PREPARING ||
    OrderStatus.DELIVERING ||
    OrderStatus.COMPLETED => null,
  };
}

/// Localized text for [PaymentMethod].
extension PaymentMethodLabel on PaymentMethod {
  String label(AppLocalizations l10n) => switch (this) {
    PaymentMethod.COD => l10n.staff_pay_cod,
    PaymentMethod.VN_PAY => 'VN PAY',
  };
}

/// Localized text for [PaymentStatus].
extension PaymentStatusLabel on PaymentStatus {
  String label(AppLocalizations l10n) => switch (this) {
    PaymentStatus.PENDING => l10n.od_pay_pending,
    PaymentStatus.COMPLETED => l10n.od_pay_completed,
    PaymentStatus.CANCELLED => l10n.od_pay_cancelled,
    PaymentStatus.FAILED => l10n.od_pay_failed,
  };
}

/// Localized text for [RefundStatus].
extension RefundStatusLabel on RefundStatus {
  String label(AppLocalizations l10n) => switch (this) {
    RefundStatus.NOT_REQUIRED => l10n.staff_refund_not_required,
    RefundStatus.REQUIRED => l10n.staff_refund_required,
  };
}

/// Badge colors for [OrderStatus], shared by every list that shows one.
extension OrderStatusColors on OrderStatus {
  ({Color background, Color foreground}) colors(ShadColorScheme scheme) =>
      switch (this) {
        OrderStatus.PENDING => (
          background: scheme.warning,
          foreground: scheme.warningForeground,
        ),
        OrderStatus.PREPARING => (
          background: scheme.special,
          foreground: scheme.specialForeground,
        ),
        OrderStatus.DELIVERING => (
          background: scheme.primary,
          foreground: scheme.primaryForeground,
        ),
        OrderStatus.COMPLETED => (
          background: scheme.positive,
          foreground: scheme.positiveForeground,
        ),
        OrderStatus.CANCELLED => (
          background: scheme.secondary,
          foreground: scheme.secondaryForeground,
        ),
        OrderStatus.REJECTED || OrderStatus.DELIVERY_FAILED => (
          background: scheme.destructive,
          foreground: scheme.destructiveForeground,
        ),
      };
}
