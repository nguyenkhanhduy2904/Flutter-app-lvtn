// lib/share/ui/component/app_toast.dart
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart'
    as styled;

class AppToast {
  static void error(BuildContext context, String message) {
    ShadToaster.of(context).show(
      ShadToast.destructive(
        title: Text(context.l10n.somethingWentWrong),
        description: Text(message),
      ),
    );
  }

  static void success(BuildContext context, String message) {
    styled.AppToast.success(context, title: message);
  }
}
