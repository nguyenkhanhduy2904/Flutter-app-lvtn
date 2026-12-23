import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

/// Localized, frontend-owned text for [UserVoucherStatus].
extension UserVoucherStatusLabel on UserVoucherStatus {
  String label(AppLocalizations l10n) => switch (this) {
    UserVoucherStatus.UNUSED => l10n.voucher_status_unused,
    UserVoucherStatus.USED => l10n.voucher_status_used,
  };
}
