import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/forgot_password_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/forgot_password_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_code_input.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/validator/auth_validators.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const _resendDelaySeconds = 60;

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _emailFormKey = GlobalKey<ShadFormState>();
  final _resetFormKey = GlobalKey<ShadFormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  Timer? _resendTimer;
  int _secondsLeft = 0;
  String _code = '';
  bool _hidePassword = true;

  @override
  void dispose() {
    _resendTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(forgotPasswordViewModelProvider);

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.forgot_password_title,
        leading: const AppBackButton(fallbackRoute: '/login'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: state.sentTo == null
              ? _buildEmailStep(state)
              : _buildResetStep(state, state.sentTo!),
        ),
      ),
    );
  }

  Widget _buildEmailStep(ForgotPasswordState state) {
    final l10n = context.l10n;

    return AppForm(
      formKey: _emailFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(
            l10n.forgot_password_intro,
            style: ShadTheme.of(context).textTheme.muted,
            textAlign: TextAlign.center,
          ),
          AppInputField(
            id: 'email',
            controller: _emailController,
            label: l10n.email,
            placeholder: l10n.auth_email_hint,
            keyboardInputType: TextInputType.emailAddress,
            enable: !state.isSending,
            validator: (value) => AuthValidators.email(context.l10n, value),
          ),
          AppButton(
            variant: AppButtonVariant.primary,
            enable: !state.isSending,
            onPressed: _submitEmail,
            child: state.isSending
                ? const _ButtonSpinner()
                : Text(l10n.verify_email_send),
          ),
        ],
      ),
    );
  }

  Widget _buildResetStep(ForgotPasswordState state, String email) {
    final l10n = context.l10n;
    final busy = state.isResetting || state.isSending;
    final toggle = _PasswordToggle(
      hidden: _hidePassword,
      onPressed: () => setState(() => _hidePassword = !_hidePassword),
    );

    return AppForm(
      formKey: _resetFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(
            l10n.forgot_password_enter_code(email),
            style: ShadTheme.of(context).textTheme.muted,
            textAlign: TextAlign.center,
          ),
          Center(
            child: AppCodeInput(
              enabled: !state.isResetting,
              onChanged: (value) => _code = value,
            ),
          ),
          AppInputField(
            id: 'newPassword',
            controller: _passwordController,
            label: l10n.new_password,
            hideText: _hidePassword,
            trailingIcon: toggle,
            enable: !state.isResetting,
            validator: (value) =>
                AuthValidators.newPassword(context.l10n, value),
          ),
          AppInputField(
            id: 'confirmPassword',
            controller: _confirmController,
            label: l10n.confirm_new_password,
            hideText: _hidePassword,
            trailingIcon: toggle,
            enable: !state.isResetting,
            validator: (value) => AuthValidators.confirmPassword(
              context.l10n,
              value,
              _passwordController.text,
            ),
          ),
          AppButton(
            variant: AppButtonVariant.primary,
            enable: !busy,
            onPressed: _submitReset,
            child: state.isResetting
                ? const _ButtonSpinner()
                : Text(l10n.forgot_password_reset),
          ),
          AppButton(
            variant: AppButtonVariant.link,
            enable: _secondsLeft == 0 && !busy,
            onPressed: () => _sendCode(email),
            child: Text(
              _secondsLeft == 0
                  ? l10n.verify_email_resend
                  : l10n.verify_email_resend_in(_secondsLeft),
            ),
          ),
          AppButton(
            variant: AppButtonVariant.link,
            enable: !busy,
            onPressed: _changeEmail,
            child: Text(l10n.forgot_password_change_email),
          ),
        ],
      ),
    );
  }

  String? _errorText() {
    final error = ref.read(forgotPasswordViewModelProvider).error;
    return error == null ? null : apiErrorText(context.l10n, error);
  }

  Future<void> _submitEmail() async {
    if (!_emailFormKey.currentState!.validate()) return;
    await _sendCode(_emailController.text.trim());
  }

  Future<void> _sendCode(String email) async {
    // The toast is drawn at the bottom of the screen, under the keyboard.
    FocusManager.instance.primaryFocus?.unfocus();

    final sent = await ref
        .read(forgotPasswordViewModelProvider.notifier)
        .sendCode(email);
    if (!mounted) return;

    if (!sent) {
      AppToast.error(
        context,
        title: context.l10n.verify_email_send_failed,
        description: _errorText(),
      );
      return;
    }

    AppToast.success(context, title: context.l10n.verify_email_sent);
    _startResendTimer();
  }

  Future<void> _submitReset() async {
    if (!_resetFormKey.currentState!.validate()) return;

    // Empty boxes are reported as spaces.
    final code = _code.replaceAll(' ', '');
    if (code.length != AppCodeInput.length) {
      AppToast.error(context, title: context.l10n.verify_email_incomplete);
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    final changed = await ref
        .read(forgotPasswordViewModelProvider.notifier)
        .resetPassword(otp: code, newPassword: _passwordController.text);
    if (!mounted) return;

    if (!changed) {
      AppToast.error(
        context,
        title: context.l10n.forgot_password_failed,
        description: _errorText(),
      );
      return;
    }

    AppToast.success(context, title: context.l10n.forgot_password_success);
    context.pop();
  }

  void _changeEmail() {
    _resendTimer?.cancel();
    _secondsLeft = 0;
    _code = '';
    _passwordController.clear();
    _confirmController.clear();
    ref.read(forgotPasswordViewModelProvider.notifier).changeEmail();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    setState(() => _secondsLeft = _resendDelaySeconds);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _secondsLeft--);
      if (_secondsLeft == 0) timer.cancel();
    });
  }
}

class _PasswordToggle extends StatelessWidget {
  const _PasswordToggle({required this.hidden, required this.onPressed});

  final bool hidden;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: onPressed,
        iconSize: 18,
        icon: Icon(hidden ? Icons.visibility_off : Icons.visibility),
      ),
    );
  }
}

class _ButtonSpinner extends StatelessWidget {
  const _ButtonSpinner();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: ShadTheme.of(context).colorScheme.primaryForeground,
      ),
    );
  }
}
