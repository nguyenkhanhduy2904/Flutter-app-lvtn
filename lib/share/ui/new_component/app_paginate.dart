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
    this.enabled = true,
  });

  /// 1-based.
  final int currentPage;
  final int totalPage;

  /// False greys out both buttons. The row itself is never hidden.
  final bool enabled;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // states hold 0 before anything has loaded; show that as "1 / 1"
    final total = totalPage < 1 ? 1 : totalPage;
    final current = currentPage.clamp(1, total);
    final canGoPrevious = enabled && current > 1;
    final canGoNext = enabled && current < total;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppButton(
          variant: AppButtonVariant.secondary,
          enable: canGoPrevious,
          onPressed: canGoPrevious ? () => onPageChanged(current - 1) : null,
          child: const Icon(LucideIcons.chevronLeft),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('$current / $total', style: theme.textTheme.small),
        ),
        AppButton(
          variant: AppButtonVariant.secondary,
          enable: canGoNext,
          onPressed: canGoNext ? () => onPageChanged(current + 1) : null,
          child: const Icon(LucideIcons.chevronRight),
        ),
      ],
    );
  }
}
