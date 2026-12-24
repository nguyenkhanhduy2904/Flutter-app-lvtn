import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_edit_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/basic_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/confirm_dialog.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/image_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/option_step.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/size_step.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Edits one section of a product. Pops `true` once it is saved.
class ProductEditPage extends StatelessWidget {
  const ProductEditPage({
    super.key,
    required this.productId,
    required this.section,
  });

  final String productId;

  /// Any step except [ProductCreateStep.review].
  final ProductCreateStep section;

  @override
  Widget build(BuildContext context) {
    // the step widgets read the create provider; here it is the edit one
    return ProviderScope(
      overrides: [
        productCreateViewModelProvider.overrideWith(
          () => ProductEditViewModel(productId, section),
        ),
      ],
      child: _EditView(section: section),
    );
  }
}

class _EditView extends ConsumerStatefulWidget {
  const _EditView({required this.section});

  final ProductCreateStep section;

  @override
  ConsumerState<_EditView> createState() => _EditViewState();
}

class _EditViewState extends ConsumerState<_EditView> {
  final _formKey = GlobalKey<ShadFormState>();

  ProductEditViewModel get _vm =>
      ref.read(productCreateViewModelProvider.notifier) as ProductEditViewModel;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) _vm.load();
    });
  }

  void _save() {
    // currentState is null for the images section, which has no ShadForm
    final form = _formKey.currentState;
    if (form != null && !form.saveAndValidate()) return;
    _vm.submit();
  }

  Future<void> _confirmDiscard() async {
    final discard = await confirmDestructive(
      context,
      title: context.l10n.edit_discard_title,
      description: context.l10n.edit_discard_body,
      keepLabel: context.l10n.create_keep_editing,
      confirmLabel: context.l10n.create_discard,
    );
    // pop() skips PopScope, so this doesn't ask again
    if (discard && mounted) context.pop();
  }

  String _sectionName() => switch (widget.section) {
    ProductCreateStep.basics => context.l10n.basics,
    ProductCreateStep.images => context.l10n.create_step_images,
    ProductCreateStep.options => context.l10n.create_step_options,
    ProductCreateStep.sizes => context.l10n.create_step_sizes,
    ProductCreateStep.review => context.l10n.create_step_review,
  };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productCreateViewModelProvider);

    ref.listen(productCreateViewModelProvider.select((s) => s.submitStatus), (
      _,
      next,
    ) {
      if (next == ProductSubmitStatus.success) {
        AppToast.success(context, title: context.l10n.productUpdated);
        context.pop(true);
      } else if (next == ProductSubmitStatus.failure) {
        AppToast.error(context, title: context.l10n.edit_failed);
      }
    });

    final saving = state.submitStatus == ProductSubmitStatus.submitting;
    // nothing is sent unless something changed: saving options or sizes gives
    // them new ids, and carts holding the old ones have to choose again
    final changed = state.original != null && state.draft != state.original;

    return PopScope(
      canPop: !saving && !changed,
      onPopInvokedWithResult: (didPop, _) {
        // never leave mid-save
        if (!didPop && !saving) _confirmDiscard();
      },
      child: Scaffold(
        appBar: AppAppBar(
          title: context.l10n.editProductSection(_sectionName()),
          leading: AppBackButton(
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        body: AppLoadingOverlay(
          isLoading:
              saving || state.loadStatus == ProductInfoLoadStatus.loading,
          child: SizedBox.expand(child: _buildBody(state)),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ShadButton(
              enabled: changed && !saving,
              onPressed: _save,
              child: Text(context.l10n.save),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(ProductCreateState state) {
    // the fields read their initial value once, so wait for the product
    switch (state.loadStatus) {
      case ProductInfoLoadStatus.initial:
      case ProductInfoLoadStatus.loading:
        return const SizedBox.shrink();

      case ProductInfoLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _vm.load(),
            child: Text(context.l10n.retry),
          ),
        );

      case ProductInfoLoadStatus.success:
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: switch (widget.section) {
            ProductCreateStep.basics => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                BasicsStep(formKey: _formKey),
                const _StatusSwitch(),
              ],
            ),
            ProductCreateStep.images => const ImagesStep(),
            ProductCreateStep.options => OptionsStep(formKey: _formKey),
            ProductCreateStep.sizes => SizesStep(formKey: _formKey),
            ProductCreateStep.review => const SizedBox.shrink(),
          },
        );
    }
  }
}

class _StatusSwitch extends ConsumerWidget {
  const _StatusSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.status),
    );
    final vm =
        ref.read(productCreateViewModelProvider.notifier)
            as ProductEditViewModel;

    return Row(
      spacing: 8,
      children: [
        ShadSwitch(
          value: status == ProductStatus.ACTIVE,
          onChanged: (on) =>
              vm.setStatus(on ? ProductStatus.ACTIVE : ProductStatus.INACTIVE),
        ),
        Text(context.l10n.active2),
      ],
    );
  }
}
