import 'dart:io';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
// + your imports for the view model, state and draft

class ReviewStep extends ConsumerWidget {
  const ReviewStep({super.key});

  static final _currency = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  // The draft holds text, so parse defensively for display
  String _money(String raw) {
    final d = Decimal.tryParse(raw.trim());
    return d == null ? raw : _currency.format(d.toDouble());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final state = ref.watch(productCreateViewModelProvider);
    final vm = ref.read(productCreateViewModelProvider.notifier);
    final d = state.draft;

    String ingredientName(String id) {
      for (final i in state.ingredients) {
        if (i.id == id) return i.name;
      }
      return 'Unknown ingredient';
    }

    final tagNames = [
      for (final t in state.tags)
        if (d.tagIds.contains(t.id)) t.name,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ---- Basics ----
        _Section(
          title: context.l10n.basics,
          onEdit: () => vm.goTo(ProductCreateStep.basics),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(d.name, style: theme.textTheme.h4),
              const SizedBox(height: 4),
              Text(
                _money(d.unitPrice),
                style: theme.textTheme.large.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (d.desc.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(d.desc.trim(), style: theme.textTheme.muted),
              ],
              if (tagNames.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final n in tagNames)
                      ShadBadge.secondary(child: Text(n)),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),

        // ---- Images ----
        _Section(
          title: context.l10n.images('${d.images.length}'),
          onEdit: () => vm.goTo(ProductCreateStep.images),
          child: d.images.isEmpty
              ? Text(context.l10n.noImages, style: theme.textTheme.muted)
              : Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < d.images.length; i++)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 64,
                          height: 64,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.file(
                                File(d.images[i].path),
                                fit: BoxFit.cover,
                                cacheWidth: 200,
                              ),
                              if (i == 0)
                                Positioned(
                                  left: 4,
                                  bottom: 4,
                                  child: ShadBadge.secondary(
                                    child: Text(context.l10n.main),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 12),

        // ---- Options ----
        _Section(
          title: context.l10n.options('${d.options.length}'),
          onEdit: () => vm.goTo(ProductCreateStep.options),
          child: d.options.isEmpty
              ? Text(context.l10n.noOptions, style: theme.textTheme.muted)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final o in d.options) ...[
                      Row(
                        children: [
                          Text(
                            o.name,
                            style: theme.textTheme.small.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (o.isRequired) ...[
                            const SizedBox(width: 8),
                            ShadBadge.outline(
                              child: Text(
                                context.l10n.required,
                                style: TextStyle(
                                  color: theme.colorScheme.foreground,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        o.items.map((i) => i.name).join(' · '),
                        style: theme.textTheme.muted,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
        ),
        const SizedBox(height: 12),

        // ---- Sizes ----
        _Section(
          title: context.l10n.sizes('${d.sizes.length}'),
          onEdit: () => vm.goTo(ProductCreateStep.sizes),
          child: d.sizes.isEmpty
              ? Text(context.l10n.noSizes, style: theme.textTheme.muted)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final s in d.sizes) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              s.name,
                              style: theme.textTheme.small.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '+ ${_money(s.additionalPrice)}',
                            style: theme.textTheme.small,
                          ),
                        ],
                      ),
                      for (final ing in s.ingredients)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            '${ingredientName(ing.ingredientId)} · ${ing.quantity}',
                            style: theme.textTheme.muted,
                          ),
                        ),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.onEdit,
    required this.child,
  });

  final String title;
  final VoidCallback onEdit;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ShadCard(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(title, style: theme.textTheme.large),
              const Spacer(),
              ShadButton.ghost(
                onPressed: onEdit,
                leading: const Icon(LucideIcons.pencil, size: 14),
                child: Text(context.l10n.edit),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
