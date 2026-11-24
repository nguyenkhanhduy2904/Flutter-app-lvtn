import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppToast {

  static void success(
    BuildContext context, {
    required String title,
    String? description,
  }) {
    ShadToaster.of(context).show(
      ShadToast(
        title: Text(title),
        description: description == null ? null : Text(description),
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
