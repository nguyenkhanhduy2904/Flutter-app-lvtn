import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/provider/app_locale_provider.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class LanguageSettingPage extends ConsumerWidget {
  const LanguageSettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = ref.watch(appLocaleProvider);
    final selectedLanguage = locale?.languageCode ?? 'system';

    return Scaffold(
      appBar: AppAppBar(title: l10n.user_language, leading: AppBackButton()),
      body: _buildLanguageOptions(selectedLanguage, (value) {
        if (value == null) return;

        final newLocale = value == 'system' ? null : Locale(value);

        ref.read(appLocaleProvider.notifier).setLocale(newLocale);
      }),
    );
  }

  Widget _buildLanguageOptions(
    String selectedLanguage,
    ValueChanged<String?> onChanged,
  ) {
    return SafeArea(
      child: SingleChildScrollView(
        child: ShadRadioGroup<String>(
          initialValue: selectedLanguage,
          onChanged: onChanged,
          items: const [
            ShadRadio(value: 'system', label: Text('System default')),
            ShadRadio(value: 'en', label: Text('English')),
            ShadRadio(value: 'vi', label: Text('Tiếng Việt')),
          ],
        ),
      ),
    );
  }
}
