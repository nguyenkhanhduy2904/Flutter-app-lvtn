import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    this.id,
    required this.value,
    required this.onChanged,
    this.label,
    this.description,
    this.validator,
  });

  final String? id;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? description;
  final String? Function(bool)? validator;

  @override
  Widget build(BuildContext context) {
    return ShadSwitchFormField(
      id: id,
      inputLabel: label == null ? null : Text(label!),
      inputSublabel: description == null ? null : Text(description!),
      initialValue: value,
      onChanged: onChanged,
      validator: validator,
    );
  }
}
