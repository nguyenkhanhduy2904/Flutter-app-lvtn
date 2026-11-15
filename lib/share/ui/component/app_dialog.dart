// lib/ui/components/app_dialog.dart
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.child,
    this.description,
    this.actions = const [],
    this.maxWidth = 425,
  });

  final String title;
  final String? description;
  final Widget child;
  final List<Widget> actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return ShadDialog(
      title: Text(title),
      description: description != null ? Text(description!) : null,
      actions: actions,
      child: Material(
        type: MaterialType.transparency, // no background, just the ink surface
        child: SizedBox(width: maxWidth, child: child),
      ),
    );
  }
}

/// Opens a dialog and returns whatever it passes to Navigator.pop.
Future<T?> showAppDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showShadDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: builder,
  );
}
