import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/basic_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/confirm_dialog.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/image_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/option_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/review_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/size_step.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ProductCreatePage extends ConsumerStatefulWidget {
  const ProductCreatePage({super.key});
  @override
  ConsumerState<ProductCreatePage> createState() => _ProductCreatePageState();
}

class _ProductCreatePageState extends ConsumerState<ProductCreatePage> {
  final _formKeys = {
    for (final s in ProductCreateStep.values) s: GlobalKey<ShadFormState>(),
  };

  void _onNext() {
    final step = ref.read(productCreateViewModelProvider).step;
    // currentState is null for steps without a ShadForm (images, review)
    final form = _formKeys[step]!.currentState;
    if (form != null && !form.saveAndValidate()) return;
    ref.read(productCreateViewModelProvider.notifier).next();
  }

  String _title(ProductCreateStep step) => switch (step) {
    ProductCreateStep.basics => context.l10n.basics,
    ProductCreateStep.images => context.l10n.create_step_images,
    ProductCreateStep.options => context.l10n.create_step_options,
    ProductCreateStep.sizes => context.l10n.create_step_sizes,
    ProductCreateStep.review => context.l10n.create_step_review,
  };

  Future<void> _confirmDiscard() async {
    final discard = await confirmDestructive(
      context,
      title: context.l10n.create_discard_title,
      description: context.l10n.create_discard_body,
      keepLabel: context.l10n.create_keep_editing,
      confirmLabel: context.l10n.create_discard,
    );
    // pop() skips PopScope, so this doesn't ask again
    if (discard && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productCreateViewModelProvider);
    final vm = ref.read(productCreateViewModelProvider.notifier);

    ref.listen(productCreateViewModelProvider.select((s) => s.submitStatus), (
      _,
      next,
    ) {
      if (next == ProductSubmitStatus.success) {
        AppToast.success(context, title: context.l10n.productCreated);
        context.pop(true);
      } else if (next == ProductSubmitStatus.failure) {
        final error = ref.read(productCreateViewModelProvider).error;
        AppToast.error(
          context,
          title: context.l10n.create_failed,
          description: error is ImageUploadFailed
              ? context.l10n.uploadError
              : apiErrorText(context.l10n, error),
        );
      }
    });

    final submitting = state.submitStatus == ProductSubmitStatus.submitting;
    final step = state.step;
    final isFirst = step == ProductCreateStep.values.first;
    final isLast = step == ProductCreateStep.review;
    final hasInput = state.draft != const ProductDraft();

    return PopScope(
      canPop: !submitting && !hasInput,
      onPopInvokedWithResult: (didPop, _) {
        // never leave mid-upload
        if (!didPop && !submitting) _confirmDiscard();
      },
      child: Scaffold(
        appBar: AppAppBar(
          title: context.l10n.newProduct(_title(step)),
          leading: AppBackButton(
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: AppLoadingOverlay(
          isLoading: submitting,
          child: Column(
            children: [
              _StepHeader(
                current: step.index,
                labels: ProductCreateStep.values.map(_title).toList(),
              ),
              Expanded(child: _buildBody(step)),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                if (!isFirst) ...[
                  Expanded(
                    child: ShadButton.outline(
                      onPressed: submitting ? null : vm.back,
                      child: Text(context.l10n.back),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: ShadButton(
                    onPressed: submitting
                        ? null
                        : (isLast ? vm.submit : _onNext),
                    child: Text(
                      isLast
                          ? context.l10n.create_submit
                          : context.l10n.create_next,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(ProductCreateStep step) {
    return SingleChildScrollView(
      key: ValueKey(step), // each step starts at the top
      padding: const EdgeInsets.all(16),
      child: switch (step) {
        ProductCreateStep.basics => BasicsStep(formKey: _formKeys[step]!),
        ProductCreateStep.images => const ImagesStep(),
        ProductCreateStep.options => OptionsStep(formKey: _formKeys[step]!),
        ProductCreateStep.sizes => SizesStep(formKey: _formKeys[step]!),
        ProductCreateStep.review => const ReviewStep(),
      },
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.current, required this.labels});
  final int current;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: i <= current
                          ? theme.colorScheme.primary
                          : theme.colorScheme.muted,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[i],
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: i == current
                        ? theme.textTheme.small
                        : theme.textTheme.muted,
                  ),
                ],
              ),
            ),
            if (i < labels.length - 1) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}
