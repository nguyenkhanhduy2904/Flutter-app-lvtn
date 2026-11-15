// lib/ui/components/app_data_table.dart
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'app_pagination.dart';

class AppDataColumn<T> {
  const AppDataColumn({
    required this.title,
    required this.cell,
    this.width, // fixed width; null = share the remaining space
  });

  final String title;
  final Widget Function(BuildContext context, T item) cell;
  final double? width;
}

class AppDataTable<T> extends StatelessWidget {
  const AppDataTable({
    super.key,
    required this.items,
    required this.columns,
    required this.page,
    required this.pageSize,
    required this.totalItems,
    required this.onPageChanged,
    this.isLoading = false,
    this.emptyMessage = 'No results',
  });

  final List<T> items; // only the CURRENT page's rows
  final List<AppDataColumn<T>> columns;
  final int page;
  final int pageSize;
  final int totalItems;
  final ValueChanged<int> onPageChanged;
  final bool isLoading;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              if (items.isEmpty && !isLoading)
                Center(child: Text(emptyMessage))
              else
                ShadTable.list(
                  header: [
                    for (final c in columns)
                      ShadTableCell.header(child: Text(c.title)),
                  ],
                  columnSpanExtent: (index) {
                    final w = columns[index].width;
                    return w != null
                        ? FixedTableSpanExtent(w)
                        : const RemainingTableSpanExtent();
                  },
                  children: [
                    for (final item in items)
                      [
                        for (final c in columns)
                          ShadTableCell(child: c.cell(context, item)),
                      ],
                  ],
                ),
              if (isLoading)
                const Positioned.fill(
                  child: ColoredBox(
                    color: Color(0x33FFFFFF),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppPagination(
          page: page,
          pageSize: pageSize,
          totalItems: totalItems,
          onPageChanged: onPageChanged,
        ),
      ],
    );
  }
}