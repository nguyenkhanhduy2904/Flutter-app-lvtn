import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppSingleSelect<T> extends StatelessWidget {
  const AppSingleSelect({
    super.key,
    this.id,
    required this.label,
    this.placeholder = "Select an option",
    required this.options,
    this.initialValue,
    this.selectedValue,
    this.onChanged,
    this.validator,
  });

  final String? id;
  final String label;
  final String placeholder;
  final List<AppSelectOption<T>> options;
  final T? initialValue;
  final T? selectedValue;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return ShadSelectFormField<T>(
      id: id,
      label: Text(label),
      placeholder: Text(placeholder),
      initialValue: initialValue,
      onChanged: onChanged,
      validator: validator,
      options: options.map((option) {
        return ShadOption<T>(value: option.value, child: Text(option.label));
      }).toList(),
      selectedOptionBuilder: (context, value) {
        final option = options.firstWhere((option) => option.value == value);
        return Text(option.label);
      },
    );
  }
}
