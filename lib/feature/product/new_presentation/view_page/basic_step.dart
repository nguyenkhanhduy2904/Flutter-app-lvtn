import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/price_input.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_multi_select.dart';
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
            validator: (v) =>
                v.trim().isEmpty ? context.l10n.create_name_required : null,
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
            initialValue: groupThousands(draft.unitPrice),
            keyboardType: TextInputType.number,
            inputFormatters: const [ThousandsFormatter()],
            // the draft keeps plain digits: "1.000" would be read as 1
            onChanged: (v) => vm.setBasic(unitPrice: stripGrouping(v)),
            validator: (v) {
              final p = parsePrice(stripGrouping(v));
              return (p == null || p <= Decimal.zero)
                  ? context.l10n.create_price_invalid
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
    final selected = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.tags),
    );
    final vm = ref.read(productCreateViewModelProvider.notifier);

    return TagMultiSelect(
      id: 'tags',
      placeholder: context.l10n.create_pick_tags,
      emptyText: context.l10n.create_no_tags,
      selected: selected,
      onChanged: (tags) => vm.setBasic(tags: tags),
    );
  }
}
