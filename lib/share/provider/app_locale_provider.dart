import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/share/shared_pref/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final appLocaleProvider = NotifierProvider<AppLocaleNotifier, Locale?>(
  AppLocaleNotifier.new,
);

class AppLocaleNotifier extends Notifier<Locale?> {
  static const _languageKey = 'language_code';

  @override
  Locale? build() {
    final prefs = ref.read(sharedPreferencesProvider);
    final languageCode = prefs.getString(_languageKey);

    if (languageCode == null) return null;
    if (!['en', 'vi'].contains(languageCode)) return null;

    return Locale(languageCode);
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale != null && !['en', 'vi'].contains(locale.languageCode)) {
      return;
    }

    final prefs = ref.read(sharedPreferencesProvider);

    state = locale;

    if (locale == null) {
      await prefs.remove(_languageKey);
    } else {
      await prefs.setString(_languageKey, locale.languageCode);
    }
  }
}
