import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/feature/upload/presentation/view_model/image_upload_view_model.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/change_avatar_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/change_avatar_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_image_picker.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ChangeAvatarDialog extends ConsumerStatefulWidget {
  const ChangeAvatarDialog({super.key});
  @override
  ConsumerState<ChangeAvatarDialog> createState() => _ChangeAvatarDialogState();
}

class _ChangeAvatarDialogState extends ConsumerState<ChangeAvatarDialog> {
  List<XFile> _showcaseImages = [];
  @override
  Widget build(BuildContext context) {
    final imgUploadState = ref.watch(imageUploadViewModelProvider);
    final changeAvatarState = ref.watch(changeAvatarViewModelProvider);
    return AppLoadingOverlay(
      isLoading:
          imgUploadState.isUploading ||
          changeAvatarState.status == ChangeAvatarStatus.submitting,
      child: ShadDialog(
        child: Column(
          children: [
            _buildImagePickerArea(),
            AppButton(
              variant: AppButtonVariant.primary,
              onPressed: _changeAvatar,
              child: Text(context.l10n.changeAvatar),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePickerArea() {
    return AppSection(
      title: context.l10n.imagePicker,
      child: Material(
        color: Colors.transparent,
        child: AppImagePicker(
          maxItems: 1,
          images: _showcaseImages,
          onChanged: (images) {
            setState(() {
              _showcaseImages = images;
            });
          },
        ),
      ),
    );
  }

  Future<void> _changeAvatar() async {
    final uploadIds = await ref
        .read(imageUploadViewModelProvider.notifier)
        .uploadAndConfirmImages(_showcaseImages, purpose: UploadPurpose.avatar);

    if (!mounted) return;

    if (uploadIds == null) {
      AppToast.error(context, title: context.l10n.uploadError);
      return;
    }

    await ref
        .read(changeAvatarViewModelProvider.notifier)
        .changeAvatar(uploadIds.first);

    if (!mounted) return;

    final currentState = ref.read(changeAvatarViewModelProvider);

    if (currentState.status == ChangeAvatarStatus.success) {
      context.pop(currentState.newUrl);
    }
  }
}
