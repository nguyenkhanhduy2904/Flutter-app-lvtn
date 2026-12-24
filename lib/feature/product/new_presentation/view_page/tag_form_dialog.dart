import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_submit_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class TagFormDialog extends ConsumerStatefulWidget {
  const TagFormDialog({super.key, this.tag});

  final TagResponse? tag;
  @override
  ConsumerState<TagFormDialog> createState() => _TagFormDialogState();
}

class _TagFormDialogState extends ConsumerState<TagFormDialog> {
  final _formKey = GlobalKey<ShadFormState>();
  final tagNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    tagNameController.text = widget.tag?.name ?? '';
  }

  @override
  void dispose() {
    tagNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tagSubmitViewModelProvider);
    final isEditing = (widget.tag != null);
    final options = [
      AppSelectOption(value: TagStatus.ACTIVE, label: context.l10n.active2),
      AppSelectOption(value: TagStatus.INACTIVE, label: context.l10n.inactive2),
    ];

    return ShadDialog(
      title: Text(
        isEditing
            ? context.l10n.tag_update_title
            : context.l10n.tag_create_title,
      ),
      child: AppLoadingOverlay(
        isLoading: state.status == TagSubmitStatus.submitting,
        child: SizedBox(
          child: AppForm(
            formKey: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                AppInputField(
                  id: "tag-name",
                  label: context.l10n.tagName,
                  controller: tagNameController,
                  placeholder: isEditing ? null : context.l10n.tag_name_hint,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return context.l10n.tag_name_required;
                    }
                    return null;
                  },
                ),
                if (isEditing)
                  AppSingleSelect(
                    id: "tag-status",
                    label: context.l10n.status,
                    options: options,
                    initialValue: widget.tag?.status,
                  ),
                AppButton(
                  variant: AppButtonVariant.primary,
                  onPressed: _submit,
                  child: Text(
                    isEditing
                        ? context.l10n.tag_update_submit
                        : context.l10n.tag_create_submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    final form = _formKey.currentState!;

    if (!form.saveAndValidate()) return;

    final values = form.value;
    final tagName = (values['tag-name'] as String).trim();

    final vm = ref.read(tagSubmitViewModelProvider.notifier);

    final tag = widget.tag;

    if (tag == null) {
      await vm.createTag(name: tagName);
    } else {
      final tagStatus = values['tag-status'] as TagStatus;

      await vm.updateTag(id: tag.id, name: tagName, status: tagStatus);
    }
    if (!mounted) return;

    final l10n = context.l10n;
    switch (ref.read(tagSubmitViewModelProvider).status) {
      case TagSubmitStatus.success:
        AppToast.success(
          context,
          title: tag == null ? l10n.tag_created : l10n.tag_updated,
        );
        Navigator.of(context).pop(true);
      // the dialog stays open, so the input is not lost
      case TagSubmitStatus.failure:
        AppToast.error(
          context,
          title: tag == null ? l10n.tag_create_failed : l10n.tag_update_failed,
        );
      case TagSubmitStatus.idle:
      case TagSubmitStatus.submitting:
        break;
    }
  }
}
