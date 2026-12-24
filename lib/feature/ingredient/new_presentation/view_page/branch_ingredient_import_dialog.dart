import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/branch_ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/import_ingredient_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/import_ingredient_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BranchIngredientImportDialog extends ConsumerStatefulWidget {
  const BranchIngredientImportDialog({
    super.key,
    required this.branchId,
    required this.branchIngredient,
  });

  final String branchId;
  final BranchIngredientDto branchIngredient;

  @override
  ConsumerState<BranchIngredientImportDialog> createState() =>
      _BranchIngredientImportDialogState();
}

class _BranchIngredientImportDialogState
    extends ConsumerState<BranchIngredientImportDialog> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _formKey = GlobalKey<ShadFormState>();
  final _quantityController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(importIngredientViewModelProvider.notifier).reset();
    });
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  Decimal? _parse(String? raw) {
    if (raw == null) return null;
    // accept both "2.5" and "2,5"
    return Decimal.tryParse(raw.trim().replaceAll(',', '.'));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    final quantity = _parse(_quantityController.text);
    if (quantity == null) return; // the validator already blocks this

    await ref
        .read(importIngredientViewModelProvider.notifier)
        .importIngredient(
          ingredientId: widget.branchIngredient.ingredient.id,
          branchId: widget.branchId,
          quantity: quantity,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(importIngredientViewModelProvider);
    final isSubmitting =
        state.importStatus == ImportIngredientSubmitStatus.submitting;
    final ingredient = widget.branchIngredient.ingredient;

    ref.listen(importIngredientViewModelProvider, (prev, next) {
      if (prev?.importStatus != ImportIngredientSubmitStatus.success &&
          next.importStatus == ImportIngredientSubmitStatus.success) {
        AppToast.success(context, title: l10n.import_ingredient_success);
        Navigator.of(context).pop(true);
      }
      if (prev?.importStatus != ImportIngredientSubmitStatus.failure &&
          next.importStatus == ImportIngredientSubmitStatus.failure) {
        AppToast.error(
          context,
          title: l10n.error_import_ingredient(
            apiErrorText(l10n, next.errorMessage),
          ),
        );
      }
    });

    return ShadDialog(
      title: Text(l10n.import_ingredient),
      description: Text(ingredient.name),
      actions: [
        AppButton(
          variant: AppButtonVariant.outline,
          onPressed: isSubmitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        AppButton(
          onPressed: isSubmitting ? null : _submit,
          variant: AppButtonVariant.primary,
          child: isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.import_ingredient),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: ShadForm(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppInputField(
                label: l10n.current_quantity,
                enable: false,
                initialValue:
                    '${widget.branchIngredient.quantity} ${ingredient.unit}',
              ),
              const SizedBox(height: 16),
              AppInputField(
                id: 'quantity',
                label: '${l10n.import_quantity} (${ingredient.unit})',
                controller: _quantityController,
                enable: !isSubmitting,
                keyboardInputType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  final v = (value ?? '').trim();
                  if (v.isEmpty) return l10n.field_required;
                  final quantity = _parse(v);
                  if (quantity == null) return l10n.quantity_not_a_number;
                  if (quantity <= Decimal.zero) return l10n.invalid_quantity;
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
