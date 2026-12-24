import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Muted label on the left, value pushed to the right.
class AppLabelValueRow extends StatelessWidget {
  const AppLabelValueRow({super.key, required this.label, required this.value});

  AppLabelValueRow.text({super.key, required this.label, required String value})
    : value = _ValueText(value);

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Row(
      children: [
        Expanded(child: Text(label, style: theme.textTheme.muted)),
        const SizedBox(width: 12),
        value,
      ],
    );
  }
}

class _ValueText extends StatelessWidget {
  const _ValueText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: ShadTheme.of(context).textTheme.p);
}
