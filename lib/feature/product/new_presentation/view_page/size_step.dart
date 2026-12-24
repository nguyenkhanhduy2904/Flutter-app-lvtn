import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/confirm_dialog.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/ingredient_select.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/price_input.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class SizesStep extends ConsumerWidget {
  const SizesStep({super.key, required this.formKey});
  final GlobalKey<ShadFormState> formKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final sizes = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.sizes),
    );
    final vm = ref.read(productCreateViewModelProvider.notifier);

    return ShadForm(
      key: formKey,
      autovalidateMode: ShadAutovalidateMode.alwaysAfterFirstValidation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (sizes.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                context.l10n.create_no_sizes_hint,
                textAlign: TextAlign.center,
                style: theme.textTheme.muted,
              ),
            ),
          for (final size in sizes) ...[
            SizeCard(key: ValueKey(size.id), size: size),
            const SizedBox(height: 12),
          ],
          ShadButton.outline(
            onPressed: vm.addSize,
            leading: const Icon(LucideIcons.plus, size: 16),
            child: Text(context.l10n.addSize),
          ),
        ],
      ),
    );
  }
}

class SizeCard extends ConsumerWidget {
  const SizeCard({super.key, required this.size});
  final SizeDraft size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final vm = ref.read(productCreateViewModelProvider.notifier);
    final price = formatPrice(size.additionalPrice);

    return ShadCard(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(context.l10n.product_size, style: theme.textTheme.small),
              const Spacer(),
              ShadIconButton.ghost(
                icon: const Icon(LucideIcons.trash2, size: 16),
                onPressed: () async {
                  final remove = await confirmDestructive(
                    context,
                    title: context.l10n.create_remove_size_title,
                    description: context.l10n.create_remove_size_body,
                    keepLabel: context.l10n.cancel,
                    confirmLabel: context.l10n.create_remove,
                  );
                  if (remove) vm.removeSize(size.id);
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          ShadInputFormField(
            id: 'size-${size.id}-name',
            label: Text(context.l10n.name),
            placeholder: Text(context.l10n.eGMedium),
            initialValue: size.name,
            onChanged: (v) => vm.updateSize(size.id, name: v),
            validator: (v) => v.trim().isEmpty
                ? context.l10n.create_size_name_required
                : null,
          ),
          const SizedBox(height: 12),

          ShadInputFormField(
            id: 'size-${size.id}-price',
            label: Text(context.l10n.additionalPrice),
            description: Text([context.l10n.addedToTheBase, ?price].join('\n')),
            initialValue: size.additionalPrice,
            keyboardType: TextInputType.number,
            onChanged: (v) => vm.updateSize(size.id, additionalPrice: v),
            validator: (v) {
              if (hasSeparator(v)) return context.l10n.create_price_digits_only;
              final p = parsePrice(v);
              return p == null ? context.l10n.create_additional_invalid : null;
            },
          ),
          const SizedBox(height: 16),

          Text(context.l10n.ingredients, style: theme.textTheme.small),
          for (final row in size.ingredients)
            _IngredientRow(
              key: ValueKey(row.id),
              sizeId: size.id,
              row: row,
              allRows: size.ingredients,
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: ShadButton.ghost(
              onPressed: () => vm.addSizeIngredient(size.id),
              leading: const Icon(LucideIcons.plus, size: 16),
              child: Text(context.l10n.addIngredient),
            ),
          ),
        ],
      ),
    );
  }
}

class _IngredientRow extends ConsumerWidget {
  const _IngredientRow({
    super.key,
    required this.sizeId,
    required this.row,
    required this.allRows,
  });

  final String sizeId;
  final SizeIngredientDraft row;
  final List<SizeIngredientDraft> allRows; // all rows of this size

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(productCreateViewModelProvider.notifier);
    // Hide ingredients already used by the other rows of this size
    final usedElsewhere = {
      for (final r in allRows)
        if (r.id != row.id && r.ingredientId.isNotEmpty) r.ingredientId,
    };

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: IngredientSelect(
              id: 'ing-${row.id}',
              selectedId: row.ingredientId,
              selectedName: row.ingredientName,
              excludedIds: usedElsewhere,
              onChanged: (ingredient) => vm.updateSizeIngredient(
                sizeId,
                row.id,
                ingredient: ingredient,
              ),
              validator: (v) =>
                  v == null ? context.l10n.create_pick_ingredient : null,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: ShadInputFormField(
              id: 'qty-${row.id}',
              placeholder: Text(context.l10n.qty),
              trailing: row.unit.isEmpty ? null : Text(row.unit),
              initialValue: row.quantity,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (v) =>
                  vm.updateSizeIngredient(sizeId, row.id, quantity: v),
              validator: (v) {
                final q = Decimal.tryParse(v.trim());
                return (q == null || q <= Decimal.zero)
                    ? context.l10n.create_quantity_invalid
                    : null;
              },
            ),
          ),
          const SizedBox(width: 4),
          ShadIconButton.ghost(
            icon: const Icon(LucideIcons.x, size: 16),
            onPressed: () => vm.removeSizeIngredient(sizeId, row.id),
          ),
        ],
      ),
    );
  }
}
