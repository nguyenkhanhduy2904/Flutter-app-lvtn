import 'package:flutter/widgets.dart';
import 'app_localizations.dart'; // adjust to wherever your AppLocalizations lives

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
