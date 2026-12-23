import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_error_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_voucher_dto.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

/// Text for the server's codes. The server's own `message` is English only,
/// so it is never shown.
String previewErrorLabel(AppLocalizations l10n, PreviewErrorCode? code) =>
    switch (code) {
      PreviewErrorCode.ADDRESS_REQUIRED => l10n.preview_error_address_required,
      PreviewErrorCode.OUT_OF_DELIVERY_RANGE => l10n.preview_error_out_of_range,
      PreviewErrorCode.BRANCH_NOT_FOUND => l10n.preview_error_branch_not_found,
      PreviewErrorCode.BRANCH_CLOSED => l10n.preview_error_branch_closed,
      PreviewErrorCode.BRANCH_REQUIRED => l10n.preview_branch_required,
      PreviewErrorCode.PRODUCT_UNAVAILABLE =>
        l10n.preview_error_product_unavailable,
      PreviewErrorCode.INVALID_SIZE => l10n.preview_error_invalid_size,
      PreviewErrorCode.INVALID_OPTION => l10n.preview_error_invalid_option,
      PreviewErrorCode.EMPTY_CART => l10n.preview_error_empty_cart,
      PreviewErrorCode.INVALID_QUANTITY => l10n.preview_error_invalid_quantity,
      PreviewErrorCode.SIZE_REQUIRED => l10n.preview_error_size_required,
      PreviewErrorCode.OPTION_REQUIRED => l10n.preview_error_option_required,
      PreviewErrorCode.DELIVERY_FEE_UNAVAILABLE =>
        l10n.preview_error_delivery_fee,
      PreviewErrorCode.PHONE_REQUIRED => l10n.preview_phone_required,
      PreviewErrorCode.CANT_FIND_USER => l10n.preview_error_user_not_found,
      null => l10n.preview_error_unknown,
    };

String voucherRejectLabel(AppLocalizations l10n, VoucherRejectReason? reason) =>
    switch (reason) {
      VoucherRejectReason.EXPIRED => l10n.preview_voucher_expired,
      VoucherRejectReason.ALREADY_USED => l10n.preview_voucher_used,
      VoucherRejectReason.NOT_OWNED => l10n.preview_voucher_not_owned,
      VoucherRejectReason.CONFLICT => l10n.preview_voucher_conflict,
      VoucherRejectReason.INACTIVE => l10n.preview_voucher_inactive,
      VoucherRejectReason.NOT_STARTED => l10n.preview_voucher_not_started,
      VoucherRejectReason.WRONG_TARGET => l10n.preview_voucher_wrong_target,
      VoucherRejectReason.FAILED_TO_APPLY => l10n.preview_voucher_failed,
      VoucherRejectReason.REJECTED || null => l10n.preview_voucher_rejected,
    };
