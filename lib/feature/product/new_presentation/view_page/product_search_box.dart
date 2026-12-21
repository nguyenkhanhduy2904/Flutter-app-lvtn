import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_search_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_search_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductSearchBox extends ConsumerStatefulWidget {
  const ProductSearchBox({super.key});

  @override
  ConsumerState<ProductSearchBox> createState() => _ProductSearchBoxState();
}

class _ProductSearchBoxState extends ConsumerState<ProductSearchBox> {
  final controller = TextEditingController();
  final focusNode = FocusNode();

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_rebuild);
    controller.addListener(_rebuild); // updates the search/clear icon
  }

  void _rebuild() => setState(() {});

  @override
  void dispose() {
    focusNode.removeListener(_rebuild);
    controller.removeListener(_rebuild);
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productSearchViewModelProvider);
    final vm = ref.read(productSearchViewModelProvider.notifier);
    final hasText = controller.text.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppInputField(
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
        if (focusNode.hasFocus && hasText) ...[
          const SizedBox(height: 4),
          _buildSuggestions(state, vm),
        ],
      ],
    );
  }

  Widget _buildSuggestions(
    ProductSearchState state,
    ProductSearchViewModel vm,
  ) {
    switch (state.status) {
      case ProductSearchStatus.initial:
        return const SizedBox.shrink();

      case ProductSearchStatus.loading:
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        );

      case ProductSearchStatus.failure:
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Text(l10n.load_product_fail),
        );

      case ProductSearchStatus.success:
        if (state.results.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Text(l10n.no_product),
          );
        }

        return ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 240),
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            children: [
              for (final product in state.results)
                InkWell(
                  onTap: () {
                    controller.clear();
                    vm.clear();
                    focusNode.unfocus();
                    context.push('/product/${product.id}');
                  },
                  child: ShadItem(
                    title: Text(product.name),
                    description: Text(CurrencyFormatter.format(product.unitPrice)),
                  ),
                ),
            ],
          ),
        );
    }
  }
}
