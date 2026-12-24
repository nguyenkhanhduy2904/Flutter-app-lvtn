enum OrderStatus {
  PENDING,
  REJECTED,
  CANCELLED,
  PREPARING,
  DELIVERING,
  COMPLETED,
  DELIVERY_FAILED,
}

enum OrderFilter { ongoing, completed, failed }

extension OrderStatusGroup on OrderStatus {
  OrderFilter get group => switch (this) {
    OrderStatus.PENDING ||
    OrderStatus.PREPARING ||
    OrderStatus.DELIVERING => OrderFilter.ongoing,
    OrderStatus.COMPLETED => OrderFilter.completed,
    OrderStatus.CANCELLED ||
    OrderStatus.REJECTED ||
    OrderStatus.DELIVERY_FAILED => OrderFilter.failed,
  };
}

enum PaymentStatus { PENDING, COMPLETED, CANCELLED, FAILED }

enum PaymentMethod { COD, VN_PAY }

enum RefundStatus { NOT_REQUIRED, REQUIRED }
