import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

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
