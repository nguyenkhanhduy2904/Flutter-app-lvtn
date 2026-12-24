import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Icon, a small label and its value underneath.
class AppInfoRow extends StatelessWidget {
  const AppInfoRow({
    super.key,
    required this.icon,
    required this.value,
    this.label,
    this.valueStyle,
    this.trailing,
  });

  final IconData icon;
  final String? label;
  final String value;

  /// Defaults to the theme's paragraph style.
  final TextStyle? valueStyle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.mutedForeground),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (label != null) Text(label!, style: theme.textTheme.muted),
              Text(value, style: valueStyle ?? theme.textTheme.p),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );
  }
}
