import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Tabs that split the width equally, and scroll instead when the longest
/// label doesn't fit its share (narrow phone, Vietnamese, large text scale).
class AppFitTabs<T> extends StatelessWidget {
  const AppFitTabs({
    super.key,
    required this.value,
    required this.labels,
    required this.onChanged,
  });

  final T value;

  /// Tabs in the order shown.
  final Map<T, String> labels;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    // same defaults ShadTab uses when it lays out its label
    final labelStyle = theme.tabsTheme.tabTextStyle ?? theme.textTheme.small;
    final tabPadding =
        (theme.tabsTheme.tabPadding ??
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6))
            .resolve(Directionality.of(context))
            .horizontal;
    final textScaler = MediaQuery.textScalerOf(context);

    double labelWidth(String text) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: labelStyle),
        textDirection: Directionality.of(context),
        textScaler: textScaler,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slot = constraints.maxWidth / labels.length;
          final needed =
              labels.values.map(labelWidth).reduce((a, b) => a > b ? a : b) +
              tabPadding +
              2; // rounding slack

          return ShadTabs<T>(
            value: value,
            onChanged: onChanged,
            gap: 0,
            scrollable: needed > slot,
            tabs: [
              for (final entry in labels.entries)
                ShadTab<T>(
                  value: entry.key,
                  child: Text(entry.value, maxLines: 1, softWrap: false),
                ),
            ],
          );
        },
      ),
    );
  }
}
