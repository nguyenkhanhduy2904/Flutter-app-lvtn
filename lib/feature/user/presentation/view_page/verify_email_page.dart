import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/verify_email_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_code_input.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const _resendDelaySeconds = 60;

class VerifyEmailPage extends ConsumerStatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  ConsumerState<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends ConsumerState<VerifyEmailPage> {
  Timer? _resendTimer;
  int _secondsLeft = 0;
  String _code = '';

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(verifyEmailViewModelProvider);
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.verify_email_title,
        leading: const AppBackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Text(
                state.codeSent
                    ? l10n.verify_email_enter_code
                    : l10n.verify_email_intro,
                style: theme.textTheme.muted,
                textAlign: TextAlign.center,
              ),
              if (!state.codeSent)
                AppButton(
                  variant: AppButtonVariant.primary,
                  enable: !state.isSending,
                  onPressed: _sendCode,
                  child: state.isSending
                      ? const _ButtonSpinner()
                      : Text(l10n.verify_email_send),
                )
              else ...[
                Center(
                  child: AppCodeInput(
                    enabled: !state.isVerifying,
                    onChanged: _onCodeChanged,
                  ),
                ),
                AppButton(
                  variant: AppButtonVariant.primary,
                  enable: !state.isVerifying,
                  onPressed: _verify,
                  child: state.isVerifying
                      ? const _ButtonSpinner()
                      : Text(l10n.verify_email_verify),
                ),
                AppButton(
                  variant: AppButtonVariant.link,
                  enable: _secondsLeft == 0 && !state.isSending,
                  onPressed: _sendCode,
                  child: Text(
                    _secondsLeft == 0
                        ? l10n.verify_email_resend
                        : l10n.verify_email_resend_in(_secondsLeft),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String? _errorText() {
    final error = ref.read(verifyEmailViewModelProvider).error;
    return error == null ? null : apiErrorText(context.l10n, error);
  }

  Future<void> _sendCode() async {
    final sent = await ref
        .read(verifyEmailViewModelProvider.notifier)
        .sendCode();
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

  void _onCodeChanged(String value) {
    _code = value;
    if (_enteredCode.length != AppCodeInput.length) return;

    // A paste fills the slots one by one, so wait until it has finished.
    scheduleMicrotask(() {
      if (mounted && _enteredCode.length == AppCodeInput.length) _verify();
    });
  }

  // Empty slots are reported as spaces.
  String get _enteredCode => _code.replaceAll(' ', '');

  Future<void> _verify() async {
    if (ref.read(verifyEmailViewModelProvider).isVerifying) return;

    final code = _enteredCode;
    if (code.length != AppCodeInput.length) {
      AppToast.error(context, title: context.l10n.verify_email_incomplete);
      return;
    }

    // The toast is drawn at the bottom of the screen, under the keyboard.
    FocusManager.instance.primaryFocus?.unfocus();

    final verified = await ref
        .read(verifyEmailViewModelProvider.notifier)
        .verify(code);
    if (!mounted) return;

    if (!verified) {
      AppToast.error(
        context,
        title: context.l10n.verify_email_failed,
        description: _errorText(),
      );
      return;
    }

    AppToast.success(context, title: context.l10n.verify_email_success);
    context.pop();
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
