// lib/feature/ingredient/presentation/page/ingredient_list_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/view/ingredient_form_dialog.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/vm/ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/component/app_data_table.dart';
import 'package:restaurant_app_fe/share/ui/component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class IngredientListPage extends ConsumerStatefulWidget {
  const IngredientListPage({super.key});

  @override
  ConsumerState<IngredientListPage> createState() => _IngredientListPageState();
}

class _IngredientListPageState extends ConsumerState<IngredientListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(ingredientListViewModelProvider.notifier).getIngredientList();
    });
  }

  Future<void> _openIngredientDialog([IngredientDto? ingredient]) async {
    final saved = await showAppDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => IngredientFormDialog(ingredient: ingredient),
    );

    if (saved == true) {
      final s = ref.read(ingredientListViewModelProvider);
      ref
          .read(ingredientListViewModelProvider.notifier)
          .getIngredientList(name: s.searchName, page: s.page);
    }
  }

  void _listenToErrors() {
    ref.listen(ingredientListViewModelProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        // ScaffoldMessenger.of(
        //   context,
        // ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));

        AppToast.error(context, next.errorMessage!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingredientListViewModelProvider);
    _listenToErrors();

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.ingredients),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _openIngredientDialog(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(IngredientListState state) {
    final hasData = state.ingredients.isNotEmpty;

    switch (state.status) {
      case IngredientListLoadStatus.initial:
        return const Center(child: CircularProgressIndicator());

      case IngredientListLoadStatus.loading:
        return hasData
            ? _buildTable(state)
            : const Center(child: CircularProgressIndicator());

      case IngredientListLoadStatus.failure:
        return hasData
            ? _buildTable(state)
            : Center(
                child: AppButton(
                  label: context.l10n.retry,
                  onPressed: () => ref
                      .read(ingredientListViewModelProvider.notifier)
                      .getIngredientList(
                        name: state.searchName,
                        page: state.page,
                      ),
                ),
              );

      case IngredientListLoadStatus.success:
        return _buildTable(state);
    }
  }

  Widget _buildTable(IngredientListState state) {
    return AppDataTable<IngredientDto>(
      items: state.ingredients,
      columns: [
        AppDataColumn(title: context.l10n.name, cell: (_, i) => Text(i.name)),
        AppDataColumn(title: context.l10n.unit, width: 80, cell: (_, i) => Text(i.unit)),
        AppDataColumn(
          title: context.l10n.status,
          width: 100,
          cell: (_, i) => ShadBadge(
            child: Text(
              i.status == IngredientStatus.ACTIVE ? 'Active' : 'Inactive',
            ),
          ),
        ),
        AppDataColumn(
          title: '',
          width: 90,
          cell: (_, i) => ShadButton.ghost(
            onPressed: () => _openIngredientDialog(i),
            child: Text(context.l10n.edit),
          ),
        ),
      ],
      page: state.page,
      pageSize: state.pageSize,
      totalItems: state.totalItems,
      isLoading: state.status == IngredientListLoadStatus.loading,
      onPageChanged: (p) => ref
          .read(ingredientListViewModelProvider.notifier)
          .getIngredientList(name: state.searchName, page: p),
    );
  }
}
