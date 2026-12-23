import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppPaginate extends StatelessWidget {
  const AppPaginate({
    super.key,
    required this.currentPage,
    required this.totalPage,
    required this.onPageChanged,
  });

  final currentPage;
  final totalPage;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    final canGoPrevious = currentPage > 1;
    final canGoNext = currentPage < totalPage;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppButton(
          variant: AppButtonVariant.secondary,
          enable: canGoPrevious,
          onPressed: canGoPrevious
              ? () => onPageChanged(currentPage - 1)
              : null,
          child: const Icon(LucideIcons.chevronLeft),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '$currentPage / $totalPage',
            style: theme.textTheme.small,
          ),
        ),
        AppButton(
          variant: AppButtonVariant.secondary,
          enable: canGoNext,
          onPressed: canGoNext ? () => onPageChanged(currentPage + 1) : null,
          child: const Icon(LucideIcons.chevronRight),
        ),
      ],
    );
  }
}
