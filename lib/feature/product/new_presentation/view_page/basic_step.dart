import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class BasicsStep extends ConsumerWidget {
  const BasicsStep({super.key, required this.formKey});
  final GlobalKey<ShadFormState> formKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(productCreateViewModelProvider.notifier);
    // read (not watch): initialValue only matters when the field is created
    final draft = ref.read(productCreateViewModelProvider).draft;

    return ShadForm(
      key: formKey,
      autovalidateMode: ShadAutovalidateMode.alwaysAfterFirstValidation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShadInputFormField(
            id: 'name',
            label: Text(context.l10n.name),
            initialValue: draft.name,
            onChanged: (v) => vm.setBasic(name: v),
            validator: (v) => v.trim().isEmpty ? 'Name is required' : null,
          ),
          const SizedBox(height: 16),
          ShadTextareaFormField(
            id: 'desc',
            label: Text(context.l10n.description),
            initialValue: draft.desc,
            onChanged: (v) => vm.setBasic(desc: v),
          ),
          const SizedBox(height: 16),
          ShadInputFormField(
            id: 'unitPrice',
            label: Text(context.l10n.unitPrice),
            initialValue: draft.unitPrice,
            keyboardType: TextInputType.number,
            onChanged: (v) => vm.setBasic(unitPrice: v),
            validator: (v) {
              final p = Decimal.tryParse(v.trim());
              return (p == null || p <= Decimal.zero)
                  ? 'Enter a valid price'
                  : null;
            },
          ),
          const SizedBox(height: 16),
          const _TagPicker(),
        ],
      ),
    );
  }
}

class _TagPicker extends ConsumerWidget {
  const _TagPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final tags = ref.watch(
      productCreateViewModelProvider.select((s) => s.tags),
    );
    final selected = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.tagIds),
    );
    final vm = ref.read(productCreateViewModelProvider.notifier);

    if (tags.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.tags, style: theme.textTheme.small),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tag in tags)
              GestureDetector(
                onTap: () {
                  final next = selected.contains(tag.id)
                      ? selected.where((id) => id != tag.id).toList()
                      : [...selected, tag.id];
                  vm.setBasic(tagIds: next);
                },
                child: selected.contains(tag.id)
                    ? ShadBadge(child: Text(tag.name))
                    : ShadBadge.outline(
                        child: Text(
                          tag.name,
                          style: TextStyle(color: theme.colorScheme.foreground),
                        ),
                      ),
              ),
          ],
        ),
      ],
    );
  }
}
