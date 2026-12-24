import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/login_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/login_view_model.dart';
import 'package:go_router/go_router.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/validator/auth_validators.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<ShadFormState>();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginViewModelProvider);

    ref.listen(loginViewModelProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        AppToast.error(
          context,
          title: apiErrorText(context.l10n, next.errorMessage),
        ); // your toast API
      }
    });

    ref.listen(authViewModelProvider, (previous, next) {
      if (previous?.authStatus != AuthStatus.authenticate &&
          next.authStatus == AuthStatus.authenticate &&
          next.userInfo!.role == "CUSTOMER") {
        context.go('/customer-home');
      }
      if (previous?.authStatus != AuthStatus.authenticate &&
          next.authStatus == AuthStatus.authenticate &&
          next.userInfo!.role == "ADMIN") {
        context.go('/admin-home');
      }
    });

    return Scaffold(
      backgroundColor: ShadTheme.of(context).colorScheme.background,
      body: SafeArea(child: _buildBody(state)),
    );
  }

  Widget _buildBody(LoginState state) {
    final theme = ShadTheme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          // Fill the viewport (minus padding) so the form sits in the middle.
          constraints: BoxConstraints(
            minHeight: (constraints.maxHeight - 32).clamp(0, double.infinity),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.auth_welcome_back,
                    style: theme.textTheme.h3,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.auth_sign_in_subtitle,
                    style: theme.textTheme.muted,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  AppForm(
                    formKey: _formKey,
                    child: AppCard(
                      width: double.infinity,
                      borderRadius: BorderRadius.circular(12),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppInputField(
                            id: 'email',
                            controller: emailController,
                            label: context.l10n.email,
                            placeholder: context.l10n.auth_email_hint,
                            enable: !state.isLoading,
                            keyboardInputType: TextInputType.emailAddress,
                            validator: (value) =>
                                AuthValidators.email(context.l10n, value),
                          ),
                          const SizedBox(height: 16),
                          AppInputField(
                            id: 'password',
                            controller: passwordController,
                            label: context.l10n.password,
                            placeholder: context.l10n.auth_password_hint,
                            enable: !state.isLoading,
                            hideText: hidePassword,
                            trailingIcon: _PasswordToggle(
                              hidden: hidePassword,
                              onPressed: _togglePassword,
                            ),
                            validator: (value) =>
                                AuthValidators.required(context.l10n, value),
                          ),
                          const SizedBox(height: 4),
                          Align(
                            alignment: Alignment.centerRight,
                            child: AppButton(
                              variant: AppButtonVariant.link,
                              enable: !state.isLoading,
                              onPressed: () => context.push('/forgot-password'),
                              child: Text(context.l10n.forgotPassword),
                            ),
                          ),
                          const SizedBox(height: 8),
                          AppButton(
                            variant: AppButtonVariant.primary,
                            enable: !state.isLoading,
                            onPressed: _login,
                            child: state.isLoading
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color:
                                          theme.colorScheme.primaryForeground,
                                    ),
                                  )
                                : Text(context.l10n.login),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        context.l10n.donTHaveAn,
                        style: theme.textTheme.muted,
                      ),
                      AppButton(
                        variant: AppButtonVariant.link,
                        enable: !state.isLoading,
                        onPressed: () => context.go('/register'),
                        child: Text(context.l10n.register),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _togglePassword() {
    setState(() => hidePassword = !hidePassword);
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    ref
        .read(loginViewModelProvider.notifier)
        .login(
          email: emailController.text.trim(),
          password: passwordController.text,
        );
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
