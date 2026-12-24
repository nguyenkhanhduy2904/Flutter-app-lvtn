import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/create_review_request.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/order_item_review_request.dart';
import 'package:restaurant_app_fe/feature/review/presentation/state/post_review_state.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view_model/post_review_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class PostReviewPage extends ConsumerStatefulWidget {
  const PostReviewPage({super.key, required this.items});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PostReviewPageState();

  final List<Order2ItemDto> items;
}

class _PostReviewPageState extends ConsumerState<PostReviewPage> {
  /// Longest comment the server accepts.
  static const int _maxCommentLength = 255;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final Map<String, int> _ratings = {}; // itemId -> 1..5
  final Map<String, TextEditingController> _comments =
      {}; // itemId -> controller

  @override
  void initState() {
    super.initState();
    for (final item in widget.items) {
      _comments[item.id] = TextEditingController();
    }
  }

  @override
  void dispose() {
    for (final c in _comments.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // While this is true the button is off, so one review can't be sent twice.
    final isSubmitting =
        ref.watch(postReviewViewModelProvider).postStatus ==
        PostReviewStatus.submitting;

    // React once to the server's answer. The provider outlives this page, so
    // only a change of status counts, not the value left by an earlier review.
    ref.listen(postReviewViewModelProvider, (previous, next) {
      if (previous?.postStatus == next.postStatus) return;

      if (next.postStatus == PostReviewStatus.success) {
        AppToast.success(context, title: l10n.review_submitted);
        Navigator.of(context).pop();
      } else if (next.postStatus == PostReviewStatus.failure) {
        AppToast.error(context, title: l10n.review_submit_failed);
      }
    });

    return Scaffold(
      appBar: AppAppBar(title: l10n.order_review, leading: AppBackButton()),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: widget.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => _buildReviewItem(widget.items[i]),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            variant: AppButtonVariant.primary,
            enable: !isSubmitting,
            onPressed: _submit,
            child: Text(l10n.submit),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewItem(Order2ItemDto item) {
    final theme = ShadTheme.of(context);
    final rating = _ratings[item.id] ?? 0;

    return ShadCard(
      child: Column(
        children: [
          Row(
            children: [
              AppAvatar(
                image: item.thumbnailUrl,
                placeholder: Icon(Icons.fastfood_outlined),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(item.name, style: theme.textTheme.large)),
            ],
          ),
          const SizedBox(height: 12),
          _buildStarPicker(
            rating: rating,
            onChanged: (v) => setState(() => _ratings[item.id] = v),
          ),
          const SizedBox(height: 12),
          ShadTextarea(
            controller: _comments[item.id],
            placeholder: Text(l10n.review_comment_hint),
            minHeight: 72,
            maxLength: _maxCommentLength,
          ),
        ],
      ),
    );
  }

  Widget _buildStarPicker({
    required int rating,
    required ValueChanged<int> onChanged,
  }) {
    return Row(
      children: [
        for (var i = 1; i <= 5; i++)
          GestureDetector(
            onTap: () => onChanged(i),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(
                i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
                size: 32,
                color: i <= rating ? Colors.amber : Colors.grey,
              ),
            ),
          ),
      ],
    );
  }

  void _submit() {
    final reviews = [
      for (final item in widget.items)
        if ((_ratings[item.id] ?? 0) > 0)
          OrderItemReviewRequest(
            orderItemId: item.id,
            rating: _ratings[item.id]!,
            comment: _commentOrNull(item.id),
          ),
    ];

    if (reviews.isEmpty) {
      AppToast.error(context, title: l10n.review_rate_at_least_one);
      return;
    }

    ref
        .read(postReviewViewModelProvider.notifier)
        .postReview(CreateReviewRequest(orderItemReviews: reviews));
  }

  String? _commentOrNull(String itemId) {
    final text = _comments[itemId]!.text.trim();
    return text.isEmpty ? null : text;
  }
}
