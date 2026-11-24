import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppDialog {
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showShadDialog<T>(
      context: context,
      builder: builder,
    );
  }
}