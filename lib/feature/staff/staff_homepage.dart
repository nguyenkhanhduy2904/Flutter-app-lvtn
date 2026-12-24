import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/staff/branch_order_page.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';

class StaffHomepage extends ConsumerWidget {
  const StaffHomepage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = ref.watch(currentBranchIdProvider);
    // staff info failed to load at login
    if (branchId == null) return const _BranchLoadFailure();

    return BranchOrderPage(branchId: branchId);
  }
}

class _BranchLoadFailure extends ConsumerStatefulWidget {
  const _BranchLoadFailure();

  @override
  ConsumerState<_BranchLoadFailure> createState() => _BranchLoadFailureState();
}

class _BranchLoadFailureState extends ConsumerState<_BranchLoadFailure> {
  bool _isRetrying = false;

  Future<void> _retry() async {
    setState(() => _isRetrying = true);
    await ref.read(authViewModelProvider.notifier).restoreSession();
    if (mounted) setState(() => _isRetrying = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 12,
              children: [
                Text(
                  context.l10n.staff_branch_load_failed,
                  textAlign: TextAlign.center,
                ),
                if (_isRetrying)
                  const CircularProgressIndicator()
                else
                  AppButton(
                    variant: AppButtonVariant.outline,
                    onPressed: _retry,
                    child: Text(context.l10n.retry),
                  ),
                AppButton(
                  variant: AppButtonVariant.ghost,
                  onPressed: () =>
                      ref.read(authViewModelProvider.notifier).logout(),
                  child: Text(context.l10n.user_logout),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
