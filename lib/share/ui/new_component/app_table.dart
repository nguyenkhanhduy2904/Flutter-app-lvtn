import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppTable<T> extends StatelessWidget {
  final List<T> items;
  final List<AppTableColumn<T>> columns;

  const AppTable({super.key, required this.items, required this.columns});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(child: Text(context.l10n.noDataAvailable));
    }
    return ShadTable.list(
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
