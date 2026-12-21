import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_submit_form_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_submit_view_model.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';

import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class IngredientFormDialog extends ConsumerStatefulWidget {
  const IngredientFormDialog({super.key, this.ingredientDto});

  final IngredientDto? ingredientDto;
  @override
  ConsumerState<IngredientFormDialog> createState() =>
      _IngredientFormDialogState();
}

class _IngredientFormDialogState extends ConsumerState<IngredientFormDialog> {
  final _formKey = GlobalKey<ShadFormState>();

  final ingreNameController = TextEditingController();
  final ingreDescController = TextEditingController();
  final ingreUnitController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ingreNameController.text = widget.ingredientDto?.name ?? "";
    ingreDescController.text = widget.ingredientDto?.description ?? "";
    ingreUnitController.text = widget.ingredientDto?.unit ?? "";
  }

  @override
  void dispose() {
    ingreNameController.dispose();
    ingreDescController.dispose();
    ingreUnitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingredientSubmitViewModelProvider);
    final isEditing = (widget.ingredientDto != null);

    final options = [
      AppSelectOption(value: IngredientStatus.ACTIVE, label: context.l10n.active),
      AppSelectOption(value: IngredientStatus.INACTIVE, label: context.l10n.inactive),
    ];

    return ShadDialog(
      title: Text(isEditing ? "Update ingredient" : "Create ingredient"),
      child: AppLoadingOverlay(
        isLoading: state.submitStatus == IngredientSubmitStatus.submitting,
        child: SizedBox(
          child: AppForm(
            formKey: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppInputField(
                  id: "ingredient-name",
                  label: context.l10n.ingredientName,
                  controller: ingreNameController,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Ingredient name can not be empty";
                    }
                    return null;
                  },
                ),
                AppInputField(
                  id: "ingredient-desc",
                  label: context.l10n.ingredientDescription,
                  controller: ingreDescController,

                  // validator: (value) {
                  //   if (value == null || value.trim().isEmpty) {
                  //     return "Tag name can not be empty";
                  //   }
                  //   return null;
                  // },
                ),
                AppInputField(
                  id: "ingredient-unit",
                  label: context.l10n.ingredientUnit,
                  controller: ingreUnitController,

                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Ingredient unit can not be empty";
                    }
                    return null;
                  },
                ),
                if (isEditing)
                  AppSingleSelect(
                    id: "ingredient-status",
                    label: context.l10n.status,
                    options: options,
                    initialValue: widget.ingredientDto?.status,
                  ),
                AppButton(
                  label: (isEditing ? "Update" : "Create"),
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submit() async {
    final form = _formKey.currentState!;

    if (!form.saveAndValidate()) return;

    final values = form.value;
    final ingredientName = (values['ingredient-name'] as String).trim();
    final ingredientUnit = (values['ingredient-unit'] as String).trim();
    final ingredientDesc = (values['ingredient-desc'] as String).trim();
    debugPrint("ingredient name:$ingredientName");

    final vm = ref.read(ingredientSubmitViewModelProvider.notifier);

    final ingredient = widget.ingredientDto;
    bool success;

    if (ingredient == null) {
      await vm.createIngredient(
        name: ingredientName,
        description: ingredientDesc,
        unit: ingredientUnit,
      );
    } else {
      final tagStatus = values['ingredient-status'] as IngredientStatus;

      await vm.updateIngredient(
        id: ingredient.id,
        name: ingredientName,
        description: ingredientDesc,
        unit: ingredientUnit,
        status: tagStatus,
      );
    }
    if (!mounted) return;

    final currentState = ref.read(ingredientSubmitViewModelProvider);

    if (currentState.submitStatus == IngredientSubmitStatus.success) {
      Navigator.of(context).pop(true);
    }
  }
}
