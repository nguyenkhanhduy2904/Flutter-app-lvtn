import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.title,
    this.description,
    this.footer,
    this.padding,
    this.width,
    this.backgroundColor,
    this.borderRadius,
  });

  final Widget child;
  final Widget? title;
  final Widget? description;
  final Widget? footer;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return ShadCard(
      width: width,
      title: title,
      description: description,
      backgroundColor: backgroundColor,
      footer: footer,
      padding: padding,
      radius: borderRadius,
      child: child,
    );
  }
}
