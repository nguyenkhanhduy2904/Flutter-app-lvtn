import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_submit_form_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_submit_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

// the backend's column limits
const int _kTextMaxLength = 255;
const int _kUnitMaxLength = 50;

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
    final l10n = context.l10n;

    final options = [
      AppSelectOption(value: IngredientStatus.ACTIVE, label: l10n.active2),
      AppSelectOption(value: IngredientStatus.INACTIVE, label: l10n.inactive2),
    ];

    return ShadDialog(
      title: Text(
        isEditing ? l10n.ingredient_update_title : l10n.ingredient_create_title,
      ),
      child: AppLoadingOverlay(
        isLoading: state.submitStatus == IngredientSubmitStatus.submitting,
        child: AppForm(
          formKey: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              AppInputField(
                id: "ingredient-name",
                label: l10n.ingredientName,
                controller: ingreNameController,
                validator: (value) => _validate(
                  value,
                  maxLength: _kTextMaxLength,
                  requiredMessage: l10n.ingredient_name_required,
                  tooLongMessage: l10n.ingredient_name_too_long,
                ),
              ),
              AppInputField(
                id: "ingredient-desc",
                label: l10n.ingredientDescription,
                controller: ingreDescController,
                validator: (value) => _validate(
                  value,
                  maxLength: _kTextMaxLength,
                  tooLongMessage: l10n.ingredient_description_too_long,
                ),
              ),
              AppInputField(
                id: "ingredient-unit",
                label: l10n.ingredientUnit,
                controller: ingreUnitController,
                validator: (value) => _validate(
                  value,
                  maxLength: _kUnitMaxLength,
                  requiredMessage: l10n.ingredient_unit_required,
                  tooLongMessage: l10n.ingredient_unit_too_long,
                ),
              ),
              if (isEditing)
                AppSingleSelect(
                  id: "ingredient-status",
                  label: l10n.status,
                  options: options,
                  initialValue: widget.ingredientDto?.status,
                ),
              AppButton(
                variant: AppButtonVariant.primary,
                onPressed: _submit,
                child: Text(
                  isEditing
                      ? l10n.ingredient_update_submit
                      : l10n.ingredient_create_submit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A null [requiredMessage] leaves the field optional.
  String? _validate(
    String? value, {
    required int maxLength,
    required String tooLongMessage,
    String? requiredMessage,
  }) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return requiredMessage;
    if (text.length > maxLength) return tooLongMessage;
    return null;
  }

  Future<void> _submit() async {
    final form = _formKey.currentState!;

    if (!form.saveAndValidate()) return;

    final values = form.value;
    final ingredientName = (values['ingredient-name'] as String).trim();
    final ingredientUnit = (values['ingredient-unit'] as String).trim();
    final ingredientDesc = (values['ingredient-desc'] as String).trim();

    final vm = ref.read(ingredientSubmitViewModelProvider.notifier);

    final ingredient = widget.ingredientDto;

    if (ingredient == null) {
      await vm.createIngredient(
        name: ingredientName,
        description: ingredientDesc,
        unit: ingredientUnit,
      );
    } else {
      // null leaves the status unchanged
      final status = values['ingredient-status'] as IngredientStatus?;

      await vm.updateIngredient(
        id: ingredient.id,
        name: ingredientName,
        description: ingredientDesc,
        unit: ingredientUnit,
        status: status,
      );
    }
    if (!mounted) return;

    final l10n = context.l10n;
    switch (ref.read(ingredientSubmitViewModelProvider).submitStatus) {
      case IngredientSubmitStatus.success:
        AppToast.success(
          context,
          title: ingredient == null
              ? l10n.ingredient_created
              : l10n.ingredient_updated,
        );
        Navigator.of(context).pop(true);
      // the dialog stays open, so the input is not lost
      case IngredientSubmitStatus.failure:
        AppToast.error(
          context,
          title: ingredient == null
              ? l10n.ingredient_create_failed
              : l10n.ingredient_update_failed,
        );
      case IngredientSubmitStatus.idle:
      case IngredientSubmitStatus.submitting:
        break;
    }
  }
}
