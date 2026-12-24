import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppTable<T> extends StatelessWidget {
  final List<T> items;
  final List<AppTableColumn<T>> columns;

  // Optional background color for a whole row, to draw attention to an item.
  // Return null (or leave unset) to keep the default row style.
  final Color? Function(T item)? rowColor;

  const AppTable({
    super.key,
    required this.items,
    required this.columns,
    this.rowColor,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(child: Text(context.l10n.noDataAvailable));
    }
    final borderColor = ShadTheme.of(context).colorScheme.border;

    return ShadTable.list(
      // null falls back to ShadTable's own row decoration
      rowSpanBackgroundDecoration: (index) {
        if (rowColor == null || index == 0) return null; // row 0 is the header
        final color = rowColor!(items[index - 1]);
        if (color == null) return null;
        return TableSpanDecoration(
          color: color,
          border: TableSpanBorder(
            trailing: index == items.length
                ? BorderSide.none
                : BorderSide(color: borderColor),
          ),
        );
      },
      columnSpanExtent: (index) {
        final width = columns[index].width;
        return FixedTableSpanExtent(width ?? 100);
      },
      header: columns.map((column) {
        return ShadTableCell.header(child: Text(column.title));
      }).toList(),
      children: items.map((item) {
        return columns.map((column) {
          return ShadTableCell(child: column.builder(item));
        }).toList();
      }),
    );
  }
}
