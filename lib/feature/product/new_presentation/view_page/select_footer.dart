import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Spinner, retry, empty text or "load more" under dropdown options.
class SelectFooter extends StatelessWidget {
  const SelectFooter({
    super.key,
    required this.isLoading,
    required this.hasFailed,
    required this.hasMore,
    required this.loadMoreFailed,
    required this.loadMoreFailedText,
    required this.onRetry,
    required this.onLoadMore,
    this.emptyText,
  });

  final bool isLoading;
  final bool hasFailed;
  final bool hasMore;
  final bool loadMoreFailed;
  final String loadMoreFailedText;
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;

  /// Set only when there is nothing to choose from.
  final String? emptyText;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (hasFailed) {
      return AppButton(
        variant: AppButtonVariant.ghost,
        onPressed: onRetry,
        child: Text(l10n.retry),
      );
    }

    if (emptyText != null) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: Text(emptyText!, style: theme.textTheme.muted),
      );
    }

    if (!hasMore) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (loadMoreFailed)
          Text(loadMoreFailedText, style: theme.textTheme.muted),
        AppButton(
          variant: AppButtonVariant.ghost,
          onPressed: onLoadMore,
          child: Text(l10n.filter_load_more),
        ),
      ],
    );
  }
}
