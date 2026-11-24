import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_bottom_nav.dart';
import 'package:go_router/go_router.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authViewModelProvider);
    final isAuthenticate = auth.authStatus == AuthStatus.authenticate;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: isAuthenticate
          ? AppBottomNav(
              currentIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) => navigationShell.goBranch(
                index,
                // tapping the active tab again returns to that tab's root
                initialLocation: index == navigationShell.currentIndex,
              ),
            )
          : null,
    );
  }
}
