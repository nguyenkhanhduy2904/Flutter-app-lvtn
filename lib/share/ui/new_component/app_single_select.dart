import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppSingleSelect<T> extends StatelessWidget {
  const AppSingleSelect({
    super.key,
    this.id,
    this.label,
    this.placeholder = "Select an option",
    required this.options,
    this.initialValue,
    this.selectedValue,
    this.onChanged,
    this.validator,
    this.errorText,
    this.enabled = true,
    this.onSearch,
    this.footer,
  });

  final String? id;
  final String? label;
  final String placeholder;
  final List<AppSelectOption<T>> options;
  final T? initialValue;
  final T? selectedValue;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T?>? onChanged;

  /// Shown as the field's error whatever [validator] says.
  final String? errorText;
  final bool enabled;

  /// Adds a search box to the dropdown.
  final ValueChanged<String>? onSearch;

  /// Stays below the options while they scroll.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final labelWidget = label == null ? null : Text(label!);
    final shadOptions = options.map((option) {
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
    }).toList();
    Widget selected(BuildContext context, T value) {
      final matches = options.where((option) => option.value == value);
      if (matches.isEmpty) return const SizedBox.shrink();
      return Text(
        matches.first.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    if (onSearch != null) {
      return ShadSelectFormField<T>.withSearch(
        id: id,
        enabled: enabled,
        label: labelWidget,
        placeholder: Text(placeholder),
        initialValue: initialValue,
        onChanged: onChanged,
        validator: validator,
        forceErrorText: errorText,
        options: shadOptions,
        selectedOptionBuilder: selected,
        onSearchChanged: onSearch,
        searchPlaceholder: Text(context.l10n.search),
        footer: footer,
      );
    }

    return ShadSelectFormField<T>(
      id: id,
      enabled: enabled,
      label: labelWidget,
      placeholder: Text(placeholder),
      initialValue: initialValue,
      onChanged: onChanged,
      validator: validator,
      forceErrorText: errorText,
      options: shadOptions,
      selectedOptionBuilder: selected,
      footer: footer,
    );
  }
}
