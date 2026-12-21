import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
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
                'No sizes yet. Add sizes like Small, Medium, Large with an '
                'extra price and the ingredients each one uses.',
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
                onPressed: () => vm.removeSize(size.id),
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
            validator: (v) => v.trim().isEmpty ? 'Size name is required' : null,
          ),
          const SizedBox(height: 12),

          ShadInputFormField(
            id: 'size-${size.id}-price',
            label: Text(context.l10n.additionalPrice),
            description: Text(context.l10n.addedToTheBase),
            initialValue: size.additionalPrice,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => vm.updateSize(size.id, additionalPrice: v),
            validator: (v) {
              final p = Decimal.tryParse(v.trim());
              return (p == null || p < Decimal.zero)
                  ? 'Enter 0 or a positive number'
                  : null;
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
    final ingredients = ref.watch(
      productCreateViewModelProvider.select((s) => s.ingredients),
    );

    // Hide ingredients already used by the other rows of this size
    final usedElsewhere = {
      for (final r in allRows)
        if (r.id != row.id && r.ingredientId.isNotEmpty) r.ingredientId,
    };
    final available = ingredients
        .where((i) => !usedElsewhere.contains(i.id))
        .toList();

    String nameOf(String id) => ingredients
        .firstWhere((i) => i.id == id, orElse: () => ingredients.first)
        .name;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: ShadSelectFormField<String>(
              id: 'ing-${row.id}',
              initialValue: row.ingredientId.isEmpty ? null : row.ingredientId,
              placeholder: Text(context.l10n.ingredient),
              options: [
                for (final i in available)
                  ShadOption(value: i.id, child: Text(i.name)),
              ],
              selectedOptionBuilder: (context, value) => Text(nameOf(value)),
              onChanged: (v) {
                if (v != null) {
                  vm.updateSizeIngredient(sizeId, row.id, ingredientId: v);
                }
              },
              validator: (v) => v == null ? 'Pick an ingredient' : null,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: ShadInputFormField(
              id: 'qty-${row.id}',
              placeholder: Text(context.l10n.qty),
              initialValue: row.quantity,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (v) =>
                  vm.updateSizeIngredient(sizeId, row.id, quantity: v),
              validator: (v) {
                final q = Decimal.tryParse(v.trim());
                return (q == null || q <= Decimal.zero) ? 'Must be > 0' : null;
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
