import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/provider/app_locale_provider.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class LanguageSettingPage extends ConsumerWidget {
  const LanguageSettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);

    return Scaffold(
      appBar: AppAppBar(title: l10n.user_language, leading: AppBackButton()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ShadCard(
            width: double.infinity,
            title: Text(l10n.user_language),
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: ShadRadioGroup<String>(
                initialValue: locale?.languageCode ?? 'system',
                spacing: 16,
                onChanged: (value) {
                  if (value == null) return;
                  ref
                      .read(appLocaleProvider.notifier)
                      .setLocale(value == 'system' ? null : Locale(value));
                },
                items: [
                  ShadRadio(value: 'system', label: Text(l10n.language_system)),
                  const ShadRadio(value: 'en', label: Text('English')),
                  const ShadRadio(value: 'vi', label: Text('Tiếng Việt')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
