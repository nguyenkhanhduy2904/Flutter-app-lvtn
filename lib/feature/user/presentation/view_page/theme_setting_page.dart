import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/provider/app_theme_mode_provider.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ThemeSettingPage extends ConsumerWidget {
  const ThemeSettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final themeMode = ref.watch(appThemeModeProvider);

    return Scaffold(
      appBar: AppAppBar(title: l10n.user_theme, leading: AppBackButton()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ShadCard(
            width: double.infinity,
            title: Text(l10n.user_theme),
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: ShadRadioGroup<ThemeMode>(
                initialValue: themeMode,
                spacing: 16,
                onChanged: (value) {
                  if (value == null) return;
                  ref.read(appThemeModeProvider.notifier).setThemeMode(value);
                },
                items: [
                  ShadRadio(
                    value: ThemeMode.system,
                    label: Text(l10n.theme_system),
                  ),
                  ShadRadio(
                    value: ThemeMode.light,
                    label: Text(l10n.theme_light),
                  ),
                  ShadRadio(
                    value: ThemeMode.dark,
                    label: Text(l10n.theme_dark),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
