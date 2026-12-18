import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

enum AppButtonVariant { primary, secondary, outline, ghost, destructive, link }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.child,
    required this.variant,
    required this.onPressed,
    this.enable = true,
    this.alignment,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool enable;
  final MainAxisAlignment? alignment;

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case AppButtonVariant.primary:
        return ShadButton(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
      case AppButtonVariant.secondary:
        return ShadButton.secondary(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
      case AppButtonVariant.destructive:
        return ShadButton.destructive(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
      case AppButtonVariant.outline:
        return ShadButton.outline(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
      case AppButtonVariant.ghost:
        return ShadButton.ghost(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
      case AppButtonVariant.link:
        return ShadButton.link(
          mainAxisAlignment: alignment,
          onPressed: onPressed,
          enabled: enable,
          child: child,
        );
    }
  }
}
