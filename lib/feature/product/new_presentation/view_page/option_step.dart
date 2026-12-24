import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/confirm_dialog.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class OptionsStep extends ConsumerWidget {
  const OptionsStep({super.key, required this.formKey});
  final GlobalKey<ShadFormState> formKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final options = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.options),
    );
    final vm = ref.read(productCreateViewModelProvider.notifier);

    return ShadForm(
      key: formKey,
      autovalidateMode: ShadAutovalidateMode.alwaysAfterFirstValidation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (options.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                context.l10n.create_no_options_hint,
                textAlign: TextAlign.center,
                style: theme.textTheme.muted,
              ),
            ),
          for (final option in options) ...[
            OptionCard(key: ValueKey(option.id), option: option),
            const SizedBox(height: 12),
          ],
          ShadButton.outline(
            onPressed: vm.addOption,
            leading: const Icon(LucideIcons.plus, size: 16),
            child: Text(context.l10n.addOption),
          ),
        ],
      ),
    );
  }
}

class OptionCard extends ConsumerWidget {
  const OptionCard({super.key, required this.option});
  final OptionDraft option;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final vm = ref.read(productCreateViewModelProvider.notifier);

    return ShadCard(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // header: title + delete the whole option
          Row(
            children: [
              Text(context.l10n.option, style: theme.textTheme.small),
              const Spacer(),
              ShadIconButton.ghost(
                icon: const Icon(LucideIcons.trash2, size: 16),
                onPressed: () async {
                  final remove = await confirmDestructive(
                    context,
                    title: context.l10n.create_remove_option_title,
                    description: context.l10n.create_remove_option_body,
                    keepLabel: context.l10n.cancel,
                    confirmLabel: context.l10n.create_remove,
                  );
                  if (remove) vm.removeOption(option.id);
                },
              ),
            ],
          ),
          const SizedBox(height: 8),

          ShadInputFormField(
            id: 'option-${option.id}-name',
            label: Text(context.l10n.name),
            placeholder: Text(context.l10n.eGSpiceLevel),
            initialValue: option.name,
            onChanged: (v) => vm.updateOption(option.id, name: v),
            validator: (v) => v.trim().isEmpty
                ? context.l10n.create_option_name_required
                : null,
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              ShadSwitch(
                value: option.isRequired,
                onChanged: (v) => vm.updateOption(option.id, isRequired: v),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.customerMustChooseOne,
                  style: theme.textTheme.muted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Text(context.l10n.create_option_items, style: theme.textTheme.small),
          for (final item in option.items)
            Padding(
              key: ValueKey(item.id),
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ShadInputFormField(
                      id: 'item-${item.id}',
                      placeholder: Text(context.l10n.eGMedium),
                      initialValue: item.name,
                      onChanged: (v) =>
                          vm.updateOptionItem(option.id, item.id, v),
                      validator: (v) => v.trim().isEmpty
                          ? context.l10n.create_item_name_required
                          : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ShadIconButton.ghost(
                    icon: const Icon(LucideIcons.x, size: 16),
                    // an option always keeps at least one item
                    onPressed: option.items.length > 1
                        ? () => vm.removeOptionItem(option.id, item.id)
                        : null,
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: ShadButton.ghost(
              onPressed: () => vm.addOptionItem(option.id),
              leading: const Icon(LucideIcons.plus, size: 16),
              child: Text(context.l10n.addItem),
            ),
          ),
        ],
      ),
    );
  }
}
