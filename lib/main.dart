import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/share/router/app_router.dart';

import 'package:shadcn_ui/shadcn_ui.dart';
void main() {
  runApp(
    const ProviderScope(
      child: RestaurantAppFE(),
    ),
  );
}

class RestaurantAppFE extends ConsumerWidget {
  const RestaurantAppFE({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter =ref.watch(appRouterProvider);
    return ShadApp.router(
      routerConfig: appRouter, // your existing GoRouter
      theme: ShadThemeData(
        brightness: Brightness.light,
        colorScheme: const ShadSlateColorScheme.light(),
      ),
      darkTheme: ShadThemeData(
        brightness: Brightness.dark,
        colorScheme: const ShadSlateColorScheme.dark(),
      ),
      builder: (context, child) {
        return ShadToaster(
          child: child!,
        );
      },
    );

  }
}
