import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppToast {
  static void success(
    BuildContext context, {
    required String title,
    String? description,
  }) {
    final theme = ShadTheme.of(context);
    final background = theme.colorScheme.positive;
    final foreground = theme.colorScheme.positiveForeground;
    final textStyle = theme.textTheme.muted.copyWith(color: foreground);

    ShadToaster.of(context).show(
      ShadToast(
        title: Text(title),
        description: description == null ? null : Text(description),
        backgroundColor: background,
        border: ShadBorder.all(color: background, width: 1),
        titleStyle: textStyle.copyWith(fontWeight: FontWeight.w500),
        descriptionStyle: textStyle,
        // The default close icon uses the page text color, not this one.
        closeIcon: _CloseButton(color: foreground),
      ),
    );
  }

  static void error(
    BuildContext context, {
    required String title,
    String? description,
  }) {
    ShadToaster.of(context).show(
      ShadToast.destructive(
        title: Text(title),
        description: description == null ? null : Text(description),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return ShadIconButton.ghost(
      icon: const Icon(LucideIcons.x, size: 16),
      width: 20,
      height: 20,
      padding: EdgeInsets.zero,
      foregroundColor: color,
      hoverForegroundColor: color,
      pressedForegroundColor: color,
      hoverBackgroundColor: Colors.transparent,
      onPressed: () => ShadToaster.of(context).hide(),
    );
  }
}
