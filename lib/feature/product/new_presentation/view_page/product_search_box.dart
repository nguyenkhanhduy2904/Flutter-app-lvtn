import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_search_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_search_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductSearchBox extends ConsumerStatefulWidget {
  const ProductSearchBox({super.key});

  @override
  ConsumerState<ProductSearchBox> createState() => _ProductSearchBoxState();
}

class _ProductSearchBoxState extends ConsumerState<ProductSearchBox> {
  final controller = TextEditingController();
  final focusNode = FocusNode();

  // Suggestions are drawn in the overlay under the field, so they float over
  // the page instead of pushing it down.
  final _link = LayerLink();
  final _suggestions = OverlayPortalController();
  final _panelKey = GlobalKey();
  double _fieldWidth = 0;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_onChanged);
    controller.addListener(_onChanged); // updates the search/clear icon
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    final show = focusNode.hasFocus && controller.text.isNotEmpty;
    if (show && !_suggestions.isShowing) {
      _suggestions.show();
    } else if (!show && _suggestions.isShowing) {
      _suggestions.hide();
    }
  }

  /// A tap anywhere but the field closes the suggestions. A tap on the
  /// suggestions themselves is outside the field too, but must not close them
  /// before it selects an item.
  void _onTapOutside(PointerDownEvent event) {
    final box = _panelKey.currentContext?.findRenderObject();
    if (box is RenderBox && box.attached) {
      final panel = box.localToGlobal(Offset.zero) & box.size;
      if (panel.contains(event.position)) return;
    }
    focusNode.unfocus();
  }

  @override
  void dispose() {
    focusNode.removeListener(_onChanged);
    controller.removeListener(_onChanged);
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(productSearchViewModelProvider.notifier);
    final hasText = controller.text.isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        _fieldWidth = constraints.maxWidth;

        return OverlayPortal(
          controller: _suggestions,
          overlayChildBuilder: (_) => CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomLeft,
            followerAnchor: Alignment.topLeft,
            offset: const Offset(0, 4),
            // the overlay gives its children tight constraints; Align lets the
            // panel take its own size
            child: Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                key: _panelKey,
                // safety net: the panel can never grow past this, whatever
                // state it is in
                constraints: BoxConstraints(
                  minWidth: _fieldWidth,
                  maxWidth: _fieldWidth,
                  maxHeight: 320,
                ),
                child: _SuggestionsPanel(
                  onSelected: (product) {
                    controller.clear();
                    vm.clear();
                    focusNode.unfocus();
                    context.push('/product/${product.id}');
                  },
                ),
              ),
            ),
          ),
          child: CompositedTransformTarget(
            link: _link,
            child: TapRegion(
              onTapOutside: _onTapOutside,
              child: AppInputField(
                controller: controller,
                focusNode: focusNode,
                placeholder: l10n.what_you_want_today,
                onChanged: vm.onQueryChanged,
                trailingIcon: SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: hasText
                        ? () {
                            controller.clear();
                            vm.clear();
                          }
                        : null,
                    icon: Icon(hasText ? Icons.close : Icons.search),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SuggestionsPanel extends ConsumerWidget {
  const _SuggestionsPanel({required this.onSelected});

  final ValueChanged<ProductSummaryResponse> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final state = ref.watch(productSearchViewModelProvider);
    final l10n = AppLocalizations.of(context)!;

    if (state.status == ProductSearchStatus.initial) {
      return const SizedBox.shrink();
    }

    Widget message(Widget child) =>
        Padding(padding: const EdgeInsets.all(16), child: child);

    final Widget content;
    switch (state.status) {
      case ProductSearchStatus.initial:
        content = const SizedBox.shrink();

      case ProductSearchStatus.loading:
        // heightFactor/widthFactor: a bare Center would fill the whole overlay
        content = message(
          const Center(
            heightFactor: 1,
            widthFactor: 1,
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );

      case ProductSearchStatus.failure:
        content = message(Text(l10n.load_product_fail));

      case ProductSearchStatus.success:
        // the search endpoint may return inactive products; the customer
        // homepage never shows them (see the note in homepage_view_model.dart)
        final results = [
          for (final p in state.results)
            if (p.status == ProductStatus.ACTIVE) p,
        ];
        content = results.isEmpty
            ? message(Text(l10n.no_product))
            : ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 280),
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  children: [
                    for (final product in results)
                      InkWell(
                        onTap: () => onSelected(product),
                        child: ShadItem(
                          title: Text(product.name),
                          description: Text(
                            CurrencyFormatter.format(product.unitPrice),
                          ),
                        ),
                      ),
                  ],
                ),
              );
    }

    return Material(
      type: MaterialType.transparency,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.popover,
          borderRadius: theme.radius,
          border: Border.all(color: theme.colorScheme.border),
          boxShadow: ShadShadows.md,
        ),
        child: ClipRRect(borderRadius: theme.radius, child: content),
      ),
    );
  }
}
