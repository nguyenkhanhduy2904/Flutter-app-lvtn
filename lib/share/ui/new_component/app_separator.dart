import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

enum SeparatorDirection { horizontal, vertical }

class AppSeparator extends StatelessWidget {
  const AppSeparator({
    super.key,
    required this.direction,
    this.borderRadius,
    this.color,
    this.margin,
  });

  final SeparatorDirection direction;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    switch (direction) {
      case SeparatorDirection.horizontal:
        return ShadSeparator.horizontal(
          margin: margin,
          color: color,
          radius: borderRadius,
        );
      case SeparatorDirection.vertical:
        return ShadSeparator.vertical(
          margin: margin,
          color: color,
          radius: borderRadius,
        );
    }
  }
}
