import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';
import 'package:restaurant_app_fe/feature/review/presentation/state/review_list_by_product_state.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view_model/review_list_by_product_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ViewReviewWidget extends ConsumerStatefulWidget {
  const ViewReviewWidget({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<ViewReviewWidget> createState() => _ViewReviewWidgetState();
}

class _ViewReviewWidgetState extends ConsumerState<ViewReviewWidget> {
  /// Last page asked for, counted from 0 like the server does.
  int _page = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() {
    return ref
        .read(reviewListByProductViewModelProvider.notifier)
        .getReviewByProductId(productId: widget.productId, page: _page);
  }

  void _goToPage(int page) {
    _page = page;
    _load();
    // Keep the reader at the start of the reviews, not mid-list.
    Scrollable.ensureVisible(
      context,
      alignment: 0.1,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reviewListByProductViewModelProvider);
    final status = state.listStatus;
    final reviews = state.response;
    final isLoading =
        status == ReviewListLoadStatus.initial ||
        status == ReviewListLoadStatus.loading;

    if (status == ReviewListLoadStatus.failure) {
      return _LoadFailed(onRetry: _load);
    }

    if (reviews.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: isLoading
              ? const CircularProgressIndicator()
              : Text(
                  context.l10n.no_review,
                  style: ShadTheme.of(context).textTheme.muted,
                ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The old page stays, faded, while the next one loads.
        IgnorePointer(
          ignoring: isLoading,
          child: Opacity(
            opacity: isLoading ? 0.5 : 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, review) in reviews.indexed) ...[
                  if (index > 0)
                    const AppSeparator(
                      direction: SeparatorDirection.horizontal,
                      margin: EdgeInsets.zero,
                    ),
                  _ReviewItem(review: review),
                ],
              ],
            ),
          ),
        ),
        if (state.totalPage > 1) ...[
          const AppSeparator(
            direction: SeparatorDirection.horizontal,
            margin: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          AppPaginate(
            currentPage: state.currentPage + 1,
            totalPage: state.totalPage,
            onPageChanged: (page) {
              if (!isLoading) _goToPage(page - 1);
            },
          ),
        ],
      ],
    );
  }
}

class _LoadFailed extends StatelessWidget {
  const _LoadFailed({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        spacing: 12,
        children: [
          Text(
            context.l10n.review_load_failed,
            textAlign: TextAlign.center,
            style: ShadTheme.of(context).textTheme.muted,
          ),
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: onRetry,
            child: Text(context.l10n.retry),
          ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.review});

  final OrderItemReviewResponse review;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final options = review.optionsName ?? const <String>[];
    final comment = review.comment?.trim() ?? '';
    final edited = review.updatedAt.isAfter(
      review.createdAt.add(const Duration(minutes: 1)),
    );
    final date = DateFormat('dd/MM/yyyy').format(review.createdAt.toLocal());

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          AppAvatar(
            image: review.userAvatarUrl,
            placeholder: const Icon(LucideIcons.user),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  review.userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.small,
                ),
                const SizedBox(height: 4),
                _Stars(rating: review.rating),
                const SizedBox(height: 4),
                Text(
                  edited ? '$date · ${context.l10n.edited}' : date,
                  style: theme.textTheme.muted,
                ),
                if (review.sizeName != null || options.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (review.sizeName != null)
                        ShadBadge.outline(child: Text(review.sizeName!)),
                      for (final option in options)
                        ShadBadge.secondary(child: Text(option)),
                    ],
                  ),
                ],
                if (comment.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(comment, style: theme.textTheme.p),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars({required this.rating});

  final int rating;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;

    return Semantics(
      label: context.l10n.review_stars(rating),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 1; i <= 5; i++)
            Icon(
              i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
              size: 16,
              color: i <= rating ? colors.warning : colors.mutedForeground,
            ),
        ],
      ),
    );
  }
}
