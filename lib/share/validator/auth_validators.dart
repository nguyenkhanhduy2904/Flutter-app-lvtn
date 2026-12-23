import 'package:restaurant_app_fe/l10n/app_localizations.dart';

/// Client-side rules for account fields. Each returns the error to show under
/// the field, or null when the value can be sent to the server.
abstract final class AuthValidators {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static const passwordMinLength = 8;
  static const passwordMaxLength = 72;

  static String? required(AppLocalizations l10n, String? value) =>
      (value ?? '').trim().isEmpty ? l10n.field_required : null;

  /// Surrounding spaces are ignored, so send the trimmed value.
  static String? email(AppLocalizations l10n, String? value) {
    final missing = required(l10n, value);
    if (missing != null) return missing;
    return _emailRegex.hasMatch(value!.trim()) ? null : l10n.invalid_email;
  }

  /// For choosing a password. Signing in only checks [required], so accounts
  /// created under other rules can still log in.
  static String? newPassword(AppLocalizations l10n, String? value) {
    final missing = required(l10n, value);
    if (missing != null) return missing;
    final length = value!.length;
    return length < passwordMinLength || length > passwordMaxLength
        ? l10n.password_lenght_invalid
        : null;
  }

  static String? confirmPassword(
    AppLocalizations l10n,
    String? value,
    String password,
  ) {
    if ((value ?? '').isEmpty) return l10n.field_required;
    return value == password ? null : l10n.passwordAndConfirmedPassword;
  }
}
