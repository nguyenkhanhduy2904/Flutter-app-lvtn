import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/staff_info.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/update_staff_info_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/staff_update_info_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class UpdateStaffInfoDialog extends ConsumerStatefulWidget {
  const UpdateStaffInfoDialog({super.key, required this.staffInfo});
  final StaffInfo staffInfo;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _UpdateStaffInfoDialogState();
}

class _UpdateStaffInfoDialogState extends ConsumerState<UpdateStaffInfoDialog> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  static const _statuses = ['ACTIVE', 'INACTIVE'];

  String? _currentStatus;
  String? _currentBranchId;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      ref.read(staffUpdateInfoViewModelProvider.notifier).loadBranches();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffUpdateInfoViewModelProvider);
    final vm = ref.read(staffUpdateInfoViewModelProvider.notifier);

    final isSubmitting = state.updateStatus == UpdateStaffInfoStatus.submitting;

    ref.listen(staffUpdateInfoViewModelProvider, (prev, next) {
      if (prev?.updateStatus != UpdateStaffInfoStatus.failure &&
          next.updateStatus == UpdateStaffInfoStatus.failure) {
        AppToast.error(
          context,
          l10n.error_update_staff_info(next.errorMessage ?? 'Unknown error'),
        );
      }
      if (prev?.updateStatus != UpdateStaffInfoStatus.success &&
          next.updateStatus == UpdateStaffInfoStatus.success) {
        context.pop(true);
        AppToast.success(context, l10n.success_update_staff_info);
      }
    });

    return ShadDialog(
      title: Text(l10n.manage_staffs),
      actions: [],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            AppInputField(
              label: l10n.name,
              enable: false,
              initialValue: widget.staffInfo.info.displayName,
            ),
            AppInputField(
              label: l10n.branch,
              enable: false,
              initialValue: widget.staffInfo.branch.name,
            ),
            AppSingleSelect(
              onChanged: (status) => {
                setState(() {
                  _currentStatus = status;
                }),
              },

              label: l10n.status,
              options: [
                for (final opt in _statuses)
                  AppSelectOption(value: opt, label: opt),
              ],
            ),
            AppSingleSelect(
              onChanged: (branch) => {
                setState(() {
                  _currentBranchId = branch;
                }),
              },
              label: l10n.branch,
              options: [
                for (final branch in state.branches)
                  AppSelectOption(value: branch.id, label: branch.name),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    enable: !isSubmitting,
                    variant: AppButtonVariant.primary,
                    onPressed: () {
                      _submit();
                    },
                    child: Text(l10n.submit),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    ref
        .read(staffUpdateInfoViewModelProvider.notifier)
        .updateStaff(
          id: widget.staffInfo.info.id,
          status: _currentStatus,
          branchId: _currentBranchId,
        );
  }
}
