import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppForm extends StatelessWidget {
  const AppForm({super.key, required this.formKey, required this.child});

  final GlobalKey<ShadFormState> formKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ShadForm(key: formKey, child: child);
  }
}
