import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';
import 'package:restaurant_app_fe/feature/review/presentation/state/review_list_by_product_state.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view_model/review_list_by_product_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ViewReviewWidget extends ConsumerStatefulWidget {
  const ViewReviewWidget({super.key, required this.productId});
  @override
  ConsumerState<ViewReviewWidget> createState() => _ViewReviewWidgetState();
  final String productId;
}

class _ViewReviewWidgetState extends ConsumerState<ViewReviewWidget> {
  String _date(DateTime d) => DateFormat('dd/MM/yyyy').format(d.toLocal());
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      _load();
    });
  }

  Future<void> _load({int page = 0}) {
    return ref
        .read(reviewListByProductViewModelProvider.notifier)
        .getReviewByProductId(productId: widget.productId, page: page);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reviewListByProductViewModelProvider);
    final isLoading = state.listStatus == ReviewListLoadStatus.loading;
    final isEmpty = state.response.isEmpty;
    final failed = state.listStatus == ReviewListLoadStatus.failure;

    if (failed) {
      return Center(
        child: AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () {
            _load(page: state.currentPage);
          },
          child: Text(l10n.retry),
        ),
      );
    }

    if (isEmpty && !isLoading && !failed) {
      return Center(child: Text(l10n.no_review));
    }

    return AppLoadingOverlay(
      isLoading: isLoading,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isLoading && isEmpty ? 120 : 0),
        child: Column(
          children: [
            for (final review in state.response) ...[
              _buildReviewItem(review),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReviewItem(OrderItemReviewResponse review) {
    final theme = ShadTheme.of(context);
    final options = review.optionsName ?? const <String>[];
    final comment = review.comment?.trim();
    final edited = review.updatedAt.isAfter(
      review.createdAt.add(const Duration(minutes: 1)),
    );
    return ShadCard(
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                image: review.userAvatarUrl,
                placeholder: Icon(Icons.person),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName, style: theme.textTheme.large),
                    Text(_date(review.createdAt), style: theme.textTheme.muted),
                    if (edited) Text(l10n.edited, style: theme.textTheme.muted),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildStars(review.rating),
          if (review.sizeName != null || options.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (review.sizeName != null)
                  ShadBadge.outline(child: Text(review.sizeName!)),
                for (final opt in options)
                  ShadBadge.secondary(child: Text(opt)),
              ],
            ),
          ],
          if (comment != null && comment.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(comment, style: theme.textTheme.p),
          ],
        ],
      ),
    );
  }

  Widget _buildStars(int rating) {
    return Row(
      children: [
        for (var i = 1; i <= 5; i++)
          Icon(
            i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
            size: 18,
            color: i <= rating ? Colors.amber : Colors.grey,
          ),
      ],
    );
  }
}
