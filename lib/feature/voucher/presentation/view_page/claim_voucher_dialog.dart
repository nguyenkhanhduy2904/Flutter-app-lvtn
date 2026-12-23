import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/claim_voucher_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/claim_voucher_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ClaimVoucherDialog extends ConsumerStatefulWidget {
  const ClaimVoucherDialog({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClaimVoucherDialogState();
}

class _ClaimVoucherDialogState extends ConsumerState<ClaimVoucherDialog> {
  final controller = TextEditingController();
  final formKey = GlobalKey<ShadFormState>();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(claimVoucherViewModelProvider);
    final vm = ref.read(claimVoucherViewModelProvider.notifier);

    ref.listen(claimVoucherViewModelProvider, (previous, next) {
      if (next.claimStatus == ClaimVoucherStatus.success) {
        context.pop(true);
        AppToast.success(
          context,
          title: context.l10n.claimSuccess('${next.response?.voucherName}'),
        );
      }
      if (previous?.claimStatus != ClaimVoucherStatus.failure &&
          next.claimStatus == ClaimVoucherStatus.failure) {
        AppToast.error(context, title: context.l10n.errorClaimVoucher);
      }
    });

    return AppLoadingOverlay(
      isLoading: state.claimStatus == ClaimVoucherStatus.submitting,
      child: ShadDialog(
        title: Text(context.l10n.claimVoucher),
        actions: [
          AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () {
              _submit(vm);
            },
            child: Text(context.l10n.claim),
          ),
        ],
        child: ShadForm(
          key: formKey,
          child: AppInputField(
            id: "code",
            label: context.l10n.voucherCode,
            controller: controller,
            onSubmitted: (_) => _submit(vm),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return context.l10n.voucher_code_required;
              }
              return null;
            },
          ),
        ),
      ),
    );
  }

  void _submit(ClaimVoucherViewModel vm) {
    // the keyboard can submit again while a claim is still in flight
    final status = ref.read(claimVoucherViewModelProvider).claimStatus;
    if (status == ClaimVoucherStatus.submitting) return;
    if (!formKey.currentState!.saveAndValidate()) return;
    final values = formKey.currentState!.value;

    final code = (values["code"] as String).trim();

    vm.claimVoucher(code: code);
  }
}
