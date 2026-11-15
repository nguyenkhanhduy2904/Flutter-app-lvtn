import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';



class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
    this.errorText,
    this.dense = false,
    this.textAlign = TextAlign.start,
    this.onChanged,
  });

  final String label;
  final TextEditingController? controller;
  final String? initialValue; // use either this or controller, not both
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? errorText;
  final bool dense; // smaller version for table cells
  final TextAlign textAlign;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: ShadTheme.of(context).textTheme.small),
        const SizedBox(height: 6),
        ShadInput(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          onChanged: onChanged,
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: TextStyle(color: ShadTheme.of(context).colorScheme.destructive),
          ),
        ],
      ],
    );
  }
}
