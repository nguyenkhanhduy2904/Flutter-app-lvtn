import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.fallbackRoute, this.onPressed});

  final String? fallbackRoute;

  /// Replaces the default pop, e.g. to go through a [PopScope].
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed:
          onPressed ??
          () {
            debugPrint("Back button pressed");
            if (context.canPop()) {
              context.pop();
            } else if (fallbackRoute != null) {
              context.go(fallbackRoute!);
            }
          },
      icon: const Icon(Icons.arrow_back),
    );
  }
}
