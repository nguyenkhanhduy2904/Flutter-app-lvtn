import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/update_staff_info_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/staff_update_info_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/branch_select.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class UpdateStaffInfoDialog extends ConsumerStatefulWidget {
  const UpdateStaffInfoDialog({super.key, required this.staffInfo});
  final StaffInfo staffInfo;
  @override
  ConsumerState<UpdateStaffInfoDialog> createState() =>
      _UpdateStaffInfoDialogState();
}

class _UpdateStaffInfoDialogState extends ConsumerState<UpdateStaffInfoDialog> {
  static const _statuses = ['ACTIVE', 'INACTIVE'];

  // start from what the staff member has now
  late String? _currentStatus = widget.staffInfo.info.status;
  late String? _currentBranchId = widget.staffInfo.branch.id;

  bool get _statusChanged =>
      _currentStatus != null && _currentStatus != widget.staffInfo.info.status;

  bool get _branchChanged =>
      _currentBranchId != null &&
      _currentBranchId != widget.staffInfo.branch.id;

  void _submit() {
    // only what changed is sent
    ref
        .read(staffUpdateInfoViewModelProvider.notifier)
        .updateStaff(
          id: widget.staffInfo.info.id,
          status: _statusChanged ? _currentStatus : null,
          branchId: _branchChanged ? _currentBranchId : null,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffUpdateInfoViewModelProvider);
    final l10n = context.l10n;
    final isSubmitting = state.updateStatus == UpdateStaffInfoStatus.submitting;
    final canSubmit = !isSubmitting && (_statusChanged || _branchChanged);

    ref.listen(staffUpdateInfoViewModelProvider, (prev, next) {
      if (prev?.updateStatus != UpdateStaffInfoStatus.failure &&
          next.updateStatus == UpdateStaffInfoStatus.failure) {
        AppToast.error(
          context,
          l10n.error_update_staff_info(apiErrorText(l10n, next.errorMessage)),
        );
      }
      if (prev?.updateStatus != UpdateStaffInfoStatus.success &&
          next.updateStatus == UpdateStaffInfoStatus.success) {
        context.pop(true);
        AppToast.success(context, l10n.success_update_staff_info);
      }
    });

    return ShadDialog(
      title: Text(l10n.edit),
      description: Text(widget.staffInfo.info.displayName),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            AppSingleSelect<String>(
              label: l10n.status,
              initialValue: _statuses.contains(widget.staffInfo.info.status)
                  ? widget.staffInfo.info.status
                  : null,
              options: [
                AppSelectOption(value: _statuses[0], label: l10n.active2),
                AppSelectOption(value: _statuses[1], label: l10n.inactive2),
              ],
              onChanged: (status) => setState(() => _currentStatus = status),
            ),
            BranchSelect(
              scope: 'staff-edit',
              label: l10n.branch,
              initialId: widget.staffInfo.branch.id,
              initialName: widget.staffInfo.branch.name,
              onChanged: (id) => setState(() => _currentBranchId = id),
            ),
            AppButton(
              variant: AppButtonVariant.primary,
              enable: canSubmit,
              onPressed: canSubmit ? _submit : null,
              child: Text(l10n.submit),
            ),
          ],
        ),
      ),
    );
  }
}
