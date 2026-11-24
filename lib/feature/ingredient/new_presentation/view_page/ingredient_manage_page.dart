import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_list_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/ingredient_form_dialog.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_form_dialog.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';

class IngredientManagePage extends ConsumerStatefulWidget {
  const IngredientManagePage({super.key});

  @override
  ConsumerState<IngredientManagePage> createState() =>
      _IngredientManagePageState();
}

class _IngredientManagePageState extends ConsumerState<IngredientManagePage> {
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

    return Scaffold(
      appBar: AppAppBar(
        title: "Ingredient Management",
        leading: AppBackButton(),
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == IngredientListLoadStatus.loading,
        child: Column(
          children: [
            AppButton(
              variant: AppButtonVariant.primary,
              onPressed: () => _openIngredientForm(),
              child: Text("Create new ingredient"),
            ),

            Expanded(child: _buildBody(state)),
          ],
        ),
      ),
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
            child: Text("Retry"),
          ),
        );

      case IngredientListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildIngredientList(IngredientListState state) {
    final columns = [
      AppTableColumn<IngredientDto>(
        title: "Name",
        builder: (ingredient) => Text(ingredient.name),
      ),
      AppTableColumn<IngredientDto>(
        title: "Status",
        builder: (ingredient) => Text(ingredient.status.toString()),
      ),
      AppTableColumn<IngredientDto>(
        title: "Unit",
        builder: (ingredient) => Text(ingredient.unit),
      ),
      AppTableColumn<IngredientDto>(
        title: "Action",
        builder: (ingredient) => AppButton(
          onPressed: () => _openIngredientForm(ingredient: ingredient),
          variant: AppButtonVariant.ghost,
          child: Text("Edit"),
        ),
      ),
    ];

    return AppTable(items: state.ingredients, columns: columns);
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
