import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/basic_step.dart';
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

  static const _titles = {
    ProductCreateStep.basics: 'Basics',
    ProductCreateStep.images: 'Images',
    ProductCreateStep.options: 'Options',
    ProductCreateStep.sizes: 'Sizes',
    ProductCreateStep.review: 'Review',
  };

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(productCreateViewModelProvider.notifier).loadLookup(),
    );
  }

  void _onNext() {
    final step = ref.read(productCreateViewModelProvider).step;
    // currentState is null for steps without a ShadForm (images, review)
    final form = _formKeys[step]!.currentState;
    if (form != null && !form.saveAndValidate()) return;
    ref.read(productCreateViewModelProvider.notifier).next();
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
        AppToast.error(
          context,
          title:
              ref.read(productCreateViewModelProvider).error ??
              'Could not create the product',
        );
      }
    });

    final submitting = state.submitStatus == ProductSubmitStatus.submitting;
    final step = state.step;
    final isFirst = step == ProductCreateStep.values.first;
    final isLast = step == ProductCreateStep.review;

    return PopScope(
      canPop: !submitting, // don't leave mid-upload
      child: Scaffold(
        appBar: AppAppBar(
          title: context.l10n.newProduct('${_titles[step]}'),
          leading: AppBackButton(),
        ),
        body: AppLoadingOverlay(
          isLoading:
              submitting || state.formStatus == ProductFormLoadStatus.loading,
          child: Column(
            children: [
              _StepHeader(
                current: step.index,
                total: ProductCreateStep.values.length,
              ),
              Expanded(child: _buildBody(state, step)),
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
                    child: Text(isLast ? 'Create product' : 'Next'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(ProductCreateState state, ProductCreateStep step) {
    if (state.formStatus == ProductFormLoadStatus.failure) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.l10n.couldNotLoadTags),
            const SizedBox(height: 12),
            ShadButton.outline(
              onPressed: () => ref
                  .read(productCreateViewModelProvider.notifier)
                  .loadLookup(),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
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
  const _StepHeader({required this.current, required this.total});
  final int current, total;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: i <= current
                      ? theme.colorScheme.primary
                      : theme.colorScheme.muted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (i < total - 1) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}
