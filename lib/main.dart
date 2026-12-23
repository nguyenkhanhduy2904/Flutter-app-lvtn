import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/provider/app_locale_provider.dart';
import 'package:restaurant_app_fe/share/provider/app_theme_mode_provider.dart';
import 'package:restaurant_app_fe/share/router/app_router.dart';
import 'package:restaurant_app_fe/share/shared_pref/shared_preferences_provider.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';

import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const RestaurantAppFE(),
    ),
  );
}

class RestaurantAppFE extends ConsumerStatefulWidget {
  const RestaurantAppFE({super.key});

  @override
  ConsumerState<RestaurantAppFE> createState() => _RestaurantAppFEState();
}

class _RestaurantAppFEState extends ConsumerState<RestaurantAppFE> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(authViewModelProvider.notifier).restoreSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    final appRouter = ref.watch(appRouterProvider);
    final locale = ref.watch(appLocaleProvider);
    final themeMode = ref.watch(appThemeModeProvider); // add this

    return ShadApp.router(
      routerConfig: appRouter,
      locale: locale,
      themeMode: themeMode, // add this
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: ShadThemeData(
        brightness: Brightness.light,
        colorScheme: const ShadSlateColorScheme.light(custom: AppColors.light),
      ),
      darkTheme: ShadThemeData(
        brightness: Brightness.dark,
        colorScheme: const ShadSlateColorScheme.dark(custom: AppColors.dark),
      ),
      builder: (context, child) => ShadToaster(child: child!),
    );
  }
}
