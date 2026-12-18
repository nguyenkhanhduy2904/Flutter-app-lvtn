import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/ingredient_form_dialog.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_form_dialog.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class IngredientManagePage extends ConsumerStatefulWidget {
  const IngredientManagePage({super.key});

  @override
  ConsumerState<IngredientManagePage> createState() =>
      _IngredientManagePageState();
}

class _IngredientManagePageState extends ConsumerState<IngredientManagePage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(ingredientListViewModelProvider.notifier).getIngredientList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingredientListViewModelProvider);
    final vm = ref.read(ingredientListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_ingredients,
        leading: AppBackButton(),
        actions: [
          IconButton(
            onPressed: () => _openIngredientForm(),
            icon: Icon(LucideIcons.plus),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == IngredientListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
    );
  }

  Widget _buildBody(IngredientListState state) {
    switch (state.status) {
      case IngredientListLoadStatus.loading:
      case IngredientListLoadStatus.success:
        return _buildIngredientList(state);
      case IngredientListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => {
              ref
                  .read(ingredientListViewModelProvider.notifier)
                  .getIngredientList(
                    ingreName: state.searchName,
                    page: state.page,
                  ),
            },
            child: Text(l10n.retry),
          ),
        );

      case IngredientListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildIngredientList(IngredientListState state) {
    final columns = [
      AppTableColumn<IngredientDto>(
        width: 150,
        title: l10n.name,
        builder: (ingredient) => Text(
          ingredient.name,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      AppTableColumn<IngredientDto>(
        title: l10n.status,
        builder: (ingredient) {
          final status = ingredient.status;
          if (status == null) {
            return Text("This doesnt suppose to happen");
          }

          final color = switch (status) {
            IngredientStatus.ACTIVE => Colors.green,
            IngredientStatus.INACTIVE => Colors.grey,
          };

          return Text(
            status.name,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<IngredientDto>(
        width: 80,
        title: l10n.unit,
        builder: (ingredient) => Text(ingredient.unit),
      ),
      AppTableColumn<IngredientDto>(
        width: 70,
        title: l10n.action,
        builder: (ingredient) => IconButton(
          onPressed: () {
            _openIngredientForm(ingredient: ingredient);
          },
          icon: Icon(Icons.edit),
        ),
      ),
    ];

    return AppTable(items: state.ingredients, columns: columns);
  }

  Widget _buildPaginate(IngredientListViewModel vm, IngredientListState state) {
    if (state.status != IngredientListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getIngredientList(page: page);
      },
    );
  }

  void _openIngredientForm({IngredientDto? ingredient}) async {
    final result = await AppDialog.show<bool>(
      context: context,
      builder: (_) => IngredientFormDialog(ingredientDto: ingredient),
    );

    if (!mounted) return;

    if (result == true) {
      final state = ref.read(ingredientListViewModelProvider);

      await ref
          .read(ingredientListViewModelProvider.notifier)
          .getIngredientList(ingreName: state.searchName, page: state.page);
    }
  }
}
