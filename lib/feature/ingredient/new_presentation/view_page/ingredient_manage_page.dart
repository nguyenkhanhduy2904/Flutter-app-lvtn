import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/ingredient_form_dialog.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const double _kPagePadding = 16;
const double _kActionWidth = 40;

class IngredientManagePage extends ConsumerStatefulWidget {
  const IngredientManagePage({super.key});

  @override
  ConsumerState<IngredientManagePage> createState() =>
      _IngredientManagePageState();
}

class _IngredientManagePageState extends ConsumerState<IngredientManagePage> {
  final _searchController = TextEditingController();

  // the applied search; paging and retry reuse it, not half-typed input
  String? _searchName;

  // kept here because state.page only moves once a request succeeds
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(1));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(ingredientListViewModelProvider.notifier)
        .getIngredientList(ingreName: _searchName, page: page);
  }

  void _search() {
    final name = _searchController.text.trim();
    _searchName = name.isEmpty ? null : name;
    _load(1);
  }

  Future<void> _openIngredientForm({IngredientDto? ingredient}) async {
    final saved = await AppDialog.show<bool>(
      context: context,
      builder: (_) => IngredientFormDialog(ingredientDto: ingredient),
    );

    if (saved == true) await _load(_requestedPage);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingredientListViewModelProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_ingredients,
        leading: const AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Tooltip(
              message: l10n.ingredient_create_title,
              child: ShadIconButton(
                icon: const Icon(LucideIcons.plus),
                onPressed: _openIngredientForm,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(_kPagePadding),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: AppInputField(
                    controller: _searchController,
                    placeholder: l10n.filter_search_name,
                    onSubmitted: (_) => _search(),
                  ),
                ),
                Tooltip(
                  message: l10n.filter_search,
                  child: ShadIconButton.outline(
                    icon: const Icon(LucideIcons.search, size: 16),
                    onPressed: _search,
                  ),
                ),
              ],
            ),
          ),
          // only the list is blocked while loading, the search stays usable
          Expanded(
            child: AppLoadingOverlay(
              isLoading: state.status == IngredientListLoadStatus.loading,
              child: SizedBox.expand(child: _buildBody(state)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: AppPaginate(
          currentPage: state.page,
          totalPage: state.totalPage,
          enabled: state.status == IngredientListLoadStatus.success,
          onPageChanged: _load,
        ),
      ),
    );
  }

  Widget _buildBody(IngredientListState state) {
    switch (state.status) {
      case IngredientListLoadStatus.loading:
      case IngredientListLoadStatus.success:
        return _IngredientList(
          ingredients: state.ingredients,
          isLoading: state.status == IngredientListLoadStatus.loading,
          onRefresh: () => _load(state.page),
          onEdit: (ingredient) => _openIngredientForm(ingredient: ingredient),
        );

      case IngredientListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case IngredientListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }
}

class _IngredientList extends StatelessWidget {
  const _IngredientList({
    required this.ingredients,
    required this.isLoading,
    required this.onRefresh,
    required this.onEdit,
  });

  final List<IngredientDto> ingredients;
  final bool isLoading;
  final RefreshCallback onRefresh;
  final ValueChanged<IngredientDto> onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (ingredients.isNotEmpty) const _IngredientListHeader(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.separated(
              // an empty list stays scrollable, so pull-to-refresh works
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: _kPagePadding,
                vertical: 8,
              ),
              itemCount: ingredients.isEmpty ? 1 : ingredients.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (ingredients.isNotEmpty) {
                  final ingredient = ingredients[index];
                  return _IngredientRow(
                    key: ValueKey(ingredient.id),
                    ingredient: ingredient,
                    onEdit: () => onEdit(ingredient),
                  );
                }
                // nothing to report until the response is in
                if (isLoading) return const SizedBox.shrink();
                return Center(child: Text(context.l10n.noDataAvailable));
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Column labels, lined up with [_IngredientRow].
class _IngredientListHeader extends StatelessWidget {
  const _IngredientListHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = ShadTheme.of(context).textTheme.muted;

    return Padding(
      // the row's own padding (16) and border (1) on top of the page padding
      padding: const EdgeInsets.symmetric(horizontal: _kPagePadding + 17),
      child: Row(
        children: [
          Expanded(child: Text(l10n.name, style: style)),
          SizedBox(
            width: _kActionWidth,
            child: Text(
              l10n.action,
              style: style,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({
    super.key,
    required this.ingredient,
    required this.onEdit,
  });

  final IngredientDto ingredient;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    // different shapes, so the state doesn't rely on color alone
    final status = switch (ingredient.status) {
      IngredientStatus.ACTIVE => (
        LucideIcons.circleCheck,
        theme.colorScheme.positive,
        l10n.active2,
      ),
      IngredientStatus.INACTIVE => (
        LucideIcons.circleOff,
        theme.colorScheme.mutedForeground,
        l10n.inactive2,
      ),
      null => null,
    };

    return ShadItem.outline(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Flexible(
            child: Text(
              ingredient.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (status case (final icon, final color, final label))
            Tooltip(
              message: label,
              child: Icon(icon, size: 16, color: color),
            ),
        ],
      ),
      description: Text(
        '${l10n.unit}: ${ingredient.unit}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      actions: SizedBox(
        width: _kActionWidth,
        child: Tooltip(
          message: l10n.edit,
          child: ShadIconButton.ghost(
            icon: const Icon(LucideIcons.pencil, size: 16),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
