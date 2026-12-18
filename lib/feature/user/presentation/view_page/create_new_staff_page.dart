import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/register_request.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/create_new_staff_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/create_new_staff_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class CreateNewStaffPage extends ConsumerStatefulWidget {
  const CreateNewStaffPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CreateNewStaffPageState();
}

class _CreateNewStaffPageState extends ConsumerState<CreateNewStaffPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _formKey = GlobalKey<ShadFormState>();

  final emailController = TextEditingController();
  final displayNameController = TextEditingController();
  final passwordController = TextEditingController();

  String? _currentBranchId;
  bool hidePassword = true;

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final vm = ref.read(createNewStaffViewModelProvider.notifier);

      vm.loadBranches();
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    displayNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    final ok = await ref
        .read(createNewStaffViewModelProvider.notifier)
        .createNewStaff(
          branchId: _currentBranchId!,
          request: RegisterRequest(
            email: emailController.text.trim(),
            displayName: displayNameController.text.trim(),
            password: passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createNewStaffViewModelProvider);
    final isLoading = state.createStatus == CreateNewStaffStatus.submitting;
    final theme = ShadTheme.of(context);

    ref.listen(createNewStaffViewModelProvider, (prev, next) {
      if (prev?.createStatus != CreateNewStaffStatus.success &&
          next.createStatus == CreateNewStaffStatus.success) {
        AppToast.success(context, title: l10n.create_staff_success);
        context.pop(true);
      }
      if (prev?.createStatus != CreateNewStaffStatus.failure &&
          next.createStatus == CreateNewStaffStatus.failure) {
        AppToast.error(
          context,
          title: l10n.error_create_staff(next.errorMessage ?? ''),
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(title: l10n.create_staff, leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: isLoading,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ShadForm(
            key: _formKey,
            child: Column(
              children: [
                AppInputField(
                  id: "email",
                  label: l10n.email,
                  controller: emailController,
                  enable: !isLoading,
                  validator: (value) {
                    final v = (value ?? '').trim();
                    if (v.isEmpty) return l10n.field_required;
                    if (!_emailRegex.hasMatch(v)) return l10n.invalid_email;
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                AppInputField(
                  id: "password",
                  controller: passwordController,
                  label: l10n.password,
                  hideText: hidePassword,
                  enable: !isLoading,
                  trailingIcon: SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                      iconSize: 18,
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                  validator: (value) {
                    final v = value ?? '';
                    if (v.trim().isEmpty) return l10n.field_required;
                    if (v.length < 8 || v.length > 72) {
                      return l10n.password_lenght_invalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                AppInputField(
                  id: "displayname",
                  label: l10n.displayname,
                  controller: displayNameController,
                  enable: !isLoading,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.field_required;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildBranchField(state),
                if (state.createStatus == CreateNewStaffStatus.failure &&
                    state.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    state.errorMessage!,
                    style: theme.textTheme.small.copyWith(
                      color: theme.colorScheme.destructive,
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    onPressed: isLoading ? null : _submit,
                    variant: AppButtonVariant.primary,
                    child: Text(l10n.create_staff),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBranchField(CreateNewStaffState state) {
    switch (state.branchListLoadStatus) {
      case BranchListLoadStatus.initial:
      case BranchListLoadStatus.loading:
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      case BranchListLoadStatus.failure:
        return AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () =>
              ref.read(createNewStaffViewModelProvider.notifier).loadBranches(),
          child: Text(l10n.retry),
        );
      case BranchListLoadStatus.success:
        return AppSingleSelect<String>(
          id: 'branch',
          label: l10n.branch,
          placeholder: l10n.select_branch,
          options: [
            for (final b in state.branches)
              AppSelectOption(value: b.id, label: b.name),
          ],
          onChanged: (value) => _currentBranchId = value,
          validator: (v) => v == null ? l10n.field_required : null,
        );
    }
  }
}
