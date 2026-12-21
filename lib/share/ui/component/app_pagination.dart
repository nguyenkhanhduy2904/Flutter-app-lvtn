// lib/ui/components/app_pagination.dart
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppPagination extends StatelessWidget {
  const AppPagination({
    super.key,
    required this.page, // 1-based
    required this.pageSize,
    required this.totalItems,
    required this.onPageChanged,
  });

  final int page;
  final int pageSize;
  final int totalItems;
  final ValueChanged<int> onPageChanged;

  int get _totalPages => totalItems == 0 ? 1 : (totalItems / pageSize).ceil();

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final first = totalItems == 0 ? 0 : (page - 1) * pageSize + 1;
    final last = (page * pageSize).clamp(0, totalItems);

    return Row(
      children: [
        Text(
          context.l10n.paginationRange(first, last, totalItems),
          style: theme.textTheme.muted,
        ),
        Spacer(),
        ShadButton.outline(
          size: ShadButtonSize.sm,
          enabled: page > 1,
          onPressed: () => onPageChanged(page - 1),
          child: Text(context.l10n.previous),
        ),
        const SizedBox(width: 12),
        Text(
          context.l10n.pageOf('${page}', '${_totalPages}'),
          style: theme.textTheme.small,
        ),
        const SizedBox(width: 12),
        ShadButton.outline(
          size: ShadButtonSize.sm,
          enabled: page < _totalPages,
          onPressed: () => onPageChanged(page + 1),
          child: Text(context.l10n.next),
        ),
      ],
    );
  }
}
