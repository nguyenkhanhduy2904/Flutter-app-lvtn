enum VoucherType {
  FIXED_OFF_ORDER,

  PERCENTAGE_OFF_ORDER,

  DELIVERY_FLAT_DISCOUNT_UNDER_KM,
}

enum VoucherTarget { ORDER, DELIVERY }

/// Values of `VoucherResponse.userVoucherStatus`.
enum UserVoucherStatus {
  UNUSED,
  USED;

  /// Null for a missing or unknown value.
  static UserVoucherStatus? parse(String? value) => values.asNameMap()[value];
}
