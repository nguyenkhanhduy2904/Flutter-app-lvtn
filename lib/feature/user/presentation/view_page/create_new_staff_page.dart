import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/data/dto/request/register_request.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/create_new_staff_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/create_new_staff_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/branch_select.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class CreateNewStaffPage extends ConsumerStatefulWidget {
  const CreateNewStaffPage({super.key});
  @override
  ConsumerState<CreateNewStaffPage> createState() => _CreateNewStaffPageState();
}

class _CreateNewStaffPageState extends ConsumerState<CreateNewStaffPage> {
  final _formKey = GlobalKey<ShadFormState>();

  final emailController = TextEditingController();
  final displayNameController = TextEditingController();
  final passwordController = TextEditingController();

  String? _currentBranchId;
  bool hidePassword = true;

  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void dispose() {
    emailController.dispose();
    displayNameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    final branchId = _currentBranchId;
    if (branchId == null) return;

    await ref
        .read(createNewStaffViewModelProvider.notifier)
        .createNewStaff(
          branchId: branchId,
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
    final l10n = context.l10n;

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
          title: l10n.error_create_staff(apiErrorText(l10n, next.errorMessage)),
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.create_staff,
        leading: const AppBackButton(),
      ),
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
                  keyboardInputType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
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
                  textInputAction: TextInputAction.next,
                  // not focusable, so "next" goes to the following field
                  trailingIcon: ExcludeFocus(
                    child: ShadIconButton.ghost(
                      width: 24,
                      height: 24,
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        hidePassword ? LucideIcons.eyeOff : LucideIcons.eye,
                        size: 16,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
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
                  textInputAction: TextInputAction.done,
                  // the longest name the server can store
                  inputFormatters: [LengthLimitingTextInputFormatter(255)],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.field_required;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                BranchSelect(
                  id: 'branch',
                  scope: 'staff-create',
                  label: l10n.branch,
                  onChanged: (id) => _currentBranchId = id,
                  validator: (v) => v == null ? l10n.field_required : null,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    enable: !isLoading,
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
}
