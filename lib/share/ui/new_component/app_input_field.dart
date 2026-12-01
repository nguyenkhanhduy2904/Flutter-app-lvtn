import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppInputField extends StatelessWidget {
  const AppInputField({
    super.key,
    this.id,
    this.label,
    this.placeholder,
    required this.controller,
    this.keyboardInputType = TextInputType.text,
    this.hideText = false,
    this.leadingIcon,
    this.trailingIcon,
    this.validator,
    this.initialValue,
    this.enable = true,
    this.focusNode,
    this.onChanged
  });

  final String? id;
  final String? label;
  final String? placeholder;
  final String? initialValue;
  final TextEditingController controller;
  final TextInputType keyboardInputType;
  final bool hideText;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final String? Function(String?)? validator;
  final bool enable;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return ShadInputFormField(
      id: id,
      label: label == null ? null : Text(label!),
      initialValue: initialValue,
      controller: controller,
      keyboardType: keyboardInputType,
      obscureText: hideText,
      leading: leadingIcon,
      trailing: trailingIcon,
      placeholder: placeholder == null ? null : Text(placeholder!),
      validator: validator,
      enabled: enable,
      focusNode: focusNode,
      onChanged: onChanged,


    );
  }
}
