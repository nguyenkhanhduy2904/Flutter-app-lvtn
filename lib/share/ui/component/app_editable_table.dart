// lib/ui/components/app_editable_table.dart
import 'package:flutter/material.dart';

class AppEditableTable<T> extends StatelessWidget {
  const AppEditableTable({
    super.key,
    required this.title,
    required this.items,
    required this.idOf,
    required this.columnTitles,
    required this.columns,
    required this.onRemove,
    this.emptyMessage = 'No items selected',
  });

  final String title;
  final List<T> items;
  final String Function(T) idOf;
  final List<String> columnTitles;
  final List<Widget Function(T)> columns;
  final void Function(T) onRemove;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: text.titleMedium),
        const SizedBox(height: 8),
        if (items.isEmpty)
          Center(child: Text(emptyMessage))
        else ...[
          Row(
            children: [
              ...columnTitles.map(
                (t) => Expanded(child: Text(t, style: text.labelLarge)),
              ),
              const SizedBox(width: 40),
            ],
          ),
          const Divider(),
          ...items.map(
            (item) => Padding(
              key: ValueKey(idOf(item)),
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  ...columns.map((build) => Expanded(child: build(item))),
                  SizedBox(
                    width: 40,
                    child: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => onRemove(item),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
