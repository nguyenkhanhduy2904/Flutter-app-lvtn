import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/change_password_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _formKey = GlobalKey<ShadFormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref
        .watch(changePasswordViewModelProvider)
        .isSubmitting;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.change_password,
        leading: const AppBackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AppForm(
            formKey: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                _PasswordField(
                  id: 'currentPassword',
                  label: l10n.current_password,
                  controller: _currentController,
                  enabled: !isSubmitting,
                  validator: (value) =>
                      (value ?? '').isEmpty ? l10n.field_required : null,
                ),
                _PasswordField(
                  id: 'newPassword',
                  label: l10n.new_password,
                  controller: _newController,
                  enabled: !isSubmitting,
                  validator: _validateNewPassword,
                ),
                _PasswordField(
                  id: 'confirmPassword',
                  label: l10n.confirm_new_password,
                  controller: _confirmController,
                  enabled: !isSubmitting,
                  validator: (value) => value != _newController.text
                      ? l10n.passwordAndConfirmedPassword
                      : null,
                ),
                AppButton(
                  variant: AppButtonVariant.primary,
                  enable: !isSubmitting,
                  onPressed: _submit,
                  child: isSubmitting
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: ShadTheme.of(
                              context,
                            ).colorScheme.primaryForeground,
                          ),
                        )
                      : Text(l10n.change_password),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _validateNewPassword(String? value) {
    final password = value ?? '';
    if (password.length < 8 || password.length > 72) {
      return context.l10n.password_lenght_invalid;
    }
    if (password == _currentController.text) {
      return context.l10n.password_same_as_current;
    }
    return null;
  }

  String? _errorText() {
    final error = ref.read(changePasswordViewModelProvider).error;
    return error == null ? null : apiErrorText(context.l10n, error);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.saveAndValidate()) return;

    // The toast is drawn at the bottom of the screen, under the keyboard.
    FocusManager.instance.primaryFocus?.unfocus();

    final changed = await ref
        .read(changePasswordViewModelProvider.notifier)
        .changePassword(
          oldPass: _currentController.text,
          newPass: _newController.text,
        );
    if (!mounted) return;

    if (!changed) {
      AppToast.error(
        context,
        title: context.l10n.password_change_failed,
        description: _errorText(),
      );
      return;
    }

    AppToast.success(context, title: context.l10n.password_changed);
    context.pop();
  }
}

class _PasswordField extends StatefulWidget {
  const _PasswordField({
    required this.id,
    required this.label,
    required this.controller,
    required this.enabled,
    required this.validator,
  });

  final String id;
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final String? Function(String?) validator;

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      id: widget.id,
      label: widget.label,
      controller: widget.controller,
      enable: widget.enabled,
      validator: widget.validator,
      hideText: _hidden,
      trailingIcon: SizedBox(
        width: 24,
        height: 24,
        child: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          iconSize: 18,
          onPressed: () => setState(() => _hidden = !_hidden),
          icon: Icon(_hidden ? Icons.visibility_off : Icons.visibility),
        ),
      ),
    );
  }
}
