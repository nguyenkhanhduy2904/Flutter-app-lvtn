import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/provider/app_theme_mode_provider.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ThemeSettingPage extends ConsumerWidget {
  const ThemeSettingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(appThemeModeProvider);

    return Scaffold(
      appBar: AppAppBar(title: l10n.user_theme, leading: AppBackButton()),
      body: _buildThemeOptions(l10n, themeMode, (value) {
        if (value == null) return;

        final newMode = ThemeMode.values.firstWhere((m) => m.name == value);
        ref.read(appThemeModeProvider.notifier).setThemeMode(newMode);
      }),
    );
  }

  Widget _buildThemeOptions(
    AppLocalizations l10n,
    ThemeMode selectedMode,
    ValueChanged<String?> onChanged,
  ) {
    return SafeArea(
      child: SingleChildScrollView(
        child: ShadRadioGroup<String>(
          initialValue: selectedMode.name,
          onChanged: onChanged,
          items: [
            ShadRadio(
              value: ThemeMode.system.name,
              label: Text(l10n.theme_system),
            ),
            ShadRadio(
              value: ThemeMode.light.name,
              label: Text(l10n.theme_light),
            ),
            ShadRadio(value: ThemeMode.dark.name, label: Text(l10n.theme_dark)),
          ],
        ),
      ),
    );
  }
}
