// lib/ui/components/app_multi_select.dart
import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppMultiSelect<T> extends StatelessWidget {
  const AppMultiSelect({
    super.key,
    required this.title,
    required this.items,
    required this.selectedIds,
    required this.idOf,
    required this.labelOf,
    required this.onChanged,
    this.placeholder = 'Select items',
  });

  final String title;
  final List<T> items;
  final Set<String> selectedIds;
  final String Function(T) idOf;
  final String Function(T) labelOf;
  final ValueChanged<Set<String>> onChanged;
  final String placeholder;

  Future<void> _openDialog(BuildContext context) {
    final working = {...selectedIds}; // local copy while dialog is open

    return showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(title),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: items.map((item) {
                final id = idOf(item);
                return CheckboxListTile(
                  title: Text(labelOf(item)),
                  value: working.contains(id),
                  onChanged: (checked) {
                    setDialogState(() {
                      checked == true ? working.add(id) : working.remove(id);
                    });
                    onChanged({...working});
                  },
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.done),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedItems = items
        .where((i) => selectedIds.contains(idOf(i)))
        .toList();

    return InkWell(
      onTap: () => _openDialog(context),
      child: InputDecorator(
        decoration: InputDecoration(labelText: title),
        child: selectedItems.isEmpty
            ? Text(placeholder)
            : Wrap(
                spacing: 6,
                children: selectedItems
                    .map((i) => Chip(label: Text(labelOf(i))))
                    .toList(),
              ),
      ),
    );
  }
}
