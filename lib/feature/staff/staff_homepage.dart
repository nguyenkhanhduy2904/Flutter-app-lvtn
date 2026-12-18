import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/staff/branch_order_page.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';

class StaffHomepage extends ConsumerWidget {
  const StaffHomepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final branchId = ref.watch(currentBranchIdProvider);
    if (branchId == null) {
      // staff info failed to load at login
      return Scaffold(
        body: Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () =>
                ref.read(authViewModelProvider.notifier).restoreSession(),
            child: Text(l10n.retry),
          ),
        ),
      );
    }

    return BranchOrderPage(branchId: branchId);
  }
}
