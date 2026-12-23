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
    this.errorText,
    this.enabled = true,
  });

  final String? id;
  final String label;
  final String placeholder;
  final List<AppSelectOption<T>> options;
  final T? initialValue;
  final T? selectedValue;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T?>? onChanged;

  /// Shown as the field's error whatever [validator] says.
  final String? errorText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ShadSelectFormField<T>(
      id: id,
      enabled: enabled,
      label: Text(label),
      placeholder: Text(placeholder),
      initialValue: initialValue,
      onChanged: onChanged,
      validator: validator,
      forceErrorText: errorText,
      options: options.map((option) {
        final description = option.description;
        return ShadOption<T>(
          value: option.value,
          child: description == null
              ? Text(option.label)
              : ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(option.label),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: ShadTheme.of(context).textTheme.muted,
                      ),
                    ],
                  ),
                ),
        );
      }).toList(),
      selectedOptionBuilder: (context, value) {
        final option = options.firstWhere((option) => option.value == value);
        return Text(option.label);
      },
    );
  }
}
