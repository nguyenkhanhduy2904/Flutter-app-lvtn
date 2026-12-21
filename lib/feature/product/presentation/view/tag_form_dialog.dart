// lib/feature/product/presentation/widget/tag_form_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/tag_state.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/tag_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/component/app_switch_tile.dart';
import 'package:restaurant_app_fe/share/ui/component/app_text_field.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class TagFormDialog extends ConsumerStatefulWidget {
  const TagFormDialog({super.key, this.tag});

  final TagResponse? tag; // null = create

  @override
  ConsumerState<TagFormDialog> createState() => _TagFormDialogState();
}

class _TagFormDialogState extends ConsumerState<TagFormDialog> {
  late final TextEditingController _nameController;
  late TagStatus _status;
  String? _nameError;

  bool get _isEditing => widget.tag != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.tag?.name ?? '');
    _status = widget.tag?.status ??
        TagStatus.ACTIVE; // assumes TagResponse has status
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Name is required');
      return;
    }
    setState(() => _nameError = null);

    final vm = ref.read(tagViewModelProvider.notifier);
    if (_isEditing) {
      vm.updateTag(id: widget.tag!.id, name: name, status: _status);
    } else {
      vm.createTag(name: name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tagViewModelProvider);
    final isSubmitting = state.status == TagSubmitStatus.submitting;

    ref.listen(tagViewModelProvider, (prev, next) {
      if (next.status == TagSubmitStatus.success &&
          prev?.status != TagSubmitStatus.success) {
        Navigator.of(context).pop(true);
      }
      if (next.status == TagSubmitStatus.failure &&
          next.errorMessage != prev?.errorMessage) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });

    return AppDialog(
      title: _isEditing ? 'Edit tag' : 'Create tag',
      description: _isEditing
          ? 'Change the tag name or status.'
          : 'Add a new tag.',
      actions: [
        ShadButton.outline(
          enabled: !isSubmitting,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        AppButton(
          label: _isEditing ? 'Save changes' : 'Create',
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
            controller: _nameController,
            errorText: _nameError,
          ),
          if (_isEditing)
            AppSwitchTile(
              title: context.l10n.active2,
              value: _status == TagStatus.ACTIVE,
              onChanged: isSubmitting
                  ? null
                  : (v) =>
                  setState(
                        () =>
                    _status = v ? TagStatus.ACTIVE : TagStatus.INACTIVE,
                  ),
            ),
        ],
      ),
    );
  }
}