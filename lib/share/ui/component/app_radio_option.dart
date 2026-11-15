// lib/ui/components/app_radio_group.dart
import 'package:flutter/material.dart';

class AppRadioOption<T> {
  const AppRadioOption({
    required this.value,
    required this.label,
    this.subtitle,
  });

  final T value;
  final String label;
  final String? subtitle;
}

class AppRadioGroup<T> extends StatelessWidget {
  const AppRadioGroup({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
    this.title,
  });

  final List<AppRadioOption<T>> options;
  final T? value; // nullable: nothing selected yet
  final ValueChanged<T?> onChanged;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Text(title!, style: Theme.of(context).textTheme.titleMedium),
        ...options.map(
          (o) => RadioListTile<T>(
            title: Text(o.label),
            subtitle: o.subtitle != null ? Text(o.subtitle!) : null,
            value: o.value,
            groupValue: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
