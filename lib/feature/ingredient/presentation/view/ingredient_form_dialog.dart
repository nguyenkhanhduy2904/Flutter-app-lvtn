// lib/feature/ingredient/presentation/widget/ingredient_form_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/state/ingredient_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/vm/ingredient_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/component/app_switch_tile.dart';
import 'package:restaurant_app_fe/share/ui/component/app_text_field.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class IngredientFormDialog extends ConsumerStatefulWidget {
  const IngredientFormDialog({super.key, this.ingredient});

  final IngredientDto? ingredient; // null = create mode

  @override
  ConsumerState<IngredientFormDialog> createState() =>
      _IngredientFormDialogState();
}

class _IngredientFormDialogState extends ConsumerState<IngredientFormDialog> {
  late final nameController = TextEditingController(
    text: widget.ingredient?.name ?? '',
  );
  late final descriptionController = TextEditingController(
    text: widget.ingredient?.description ?? '',
  );
  late final unitController = TextEditingController(
    text: widget.ingredient?.unit ?? '',
  );

  late bool isActive =
      (widget.ingredient?.status ?? IngredientStatus.ACTIVE) ==
      IngredientStatus.ACTIVE;

  String? nameError;
  String? unitError;

  bool get isEditing => widget.ingredient != null;

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    unitController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = nameController.text.trim();
    final unit = unitController.text.trim();
    final description = descriptionController.text.trim();

    setState(() {
      nameError = name.isEmpty ? 'Name is required' : null;
      unitError = unit.isEmpty ? 'Unit is required' : null;
    });
    if (nameError != null || unitError != null) return;

    final vm = ref.read(ingredientViewModelProvider.notifier);

    if (isEditing) {
      vm.updateIngredient(
        id: widget.ingredient!.id,
        name: name,
        unit: unit,
        description: description,
        status: isActive ? IngredientStatus.ACTIVE : IngredientStatus.INACTIVE,
      );
    } else {
      vm.createIngredient(name: name, unit: unit, description: description);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingredientViewModelProvider);
    final isSubmitting = state.status == IngredientSubmitStatus.submitting;

    ref.listen(ingredientViewModelProvider, (previous, next) {
      if (next.status == IngredientSubmitStatus.success &&
          previous?.status != IngredientSubmitStatus.success) {
        Navigator.of(context).pop(true); // list page reloads on true
      }
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return AppDialog(
      title: isEditing ? 'Edit ingredient' : 'Create ingredient',
      actions: [
        ShadButton.outline(
          enabled: !isSubmitting,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        AppButton(
          label: isEditing ? 'Save changes' : 'Create',
          isLoading: isSubmitting,
          onPressed: _submit,
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          AppTextField(
            label: context.l10n.name,
            controller: nameController,
            errorText: nameError,
          ),
          AppTextField(label: context.l10n.description, controller: descriptionController),
          AppTextField(
            label: context.l10n.unit,
            controller: unitController,
            errorText: unitError,
          ),
          if (isEditing)
            AppSwitchTile(
              title: context.l10n.active2,
              value: isActive,
              onChanged: isSubmitting
                  ? null
                  : (v) => setState(() => isActive = v),
            ),
        ],
      ),
    );
  }
}
