import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/login_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/login_view_model.dart';
import 'package:go_router/go_router.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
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

  bool hidePassword = true;
  // bool loading = false;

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
          title: next.errorMessage ?? "Something when wrong",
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

    // _listenToLoginState();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: _buildBody(state),
        ),
      ),

      backgroundColor: ShadTheme.of(context).colorScheme.background,
    );
  }

  Widget _buildBody(LoginState state) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300, maxHeight: 500),
        child: AppCard(
          title: SizedBox(
            width: double.infinity,
            child: Text(context.l10n.login, textAlign: TextAlign.center),
          ),
          footer: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.donTHaveAn),
                AppButton(
                  variant: AppButtonVariant.link,

                  enable: !state.isLoading,
                  onPressed: () {
                    // Navigate to register page
                    context.go("/register");
                  },
                  child: Text(
                    context.l10n.register,
                    style: TextStyle(
                      color: Color(0xFF0000EE),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          borderRadius: BorderRadius.circular(12),
          child: Column(
            children: [
              AppInputField(
                controller: emailController,
                label: context.l10n.email,
                placeholder: "Enter your email...",
                enable: !state.isLoading,
              ),
              SizedBox(height: 10),
              AppInputField(
                controller: passwordController,
                label: context.l10n.password,
                hideText: hidePassword,
                placeholder: "Enter your password",
                enable: !state.isLoading,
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
              ),
              SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: AppButton(
                  variant: AppButtonVariant.link,
                  enable: !state.isLoading,
                  onPressed: () {},
                  child: Text(
                    context.l10n.forgotPassword,
                    style: TextStyle(
                      color: const Color(0xFF0000EE),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              SizedBox(
                width: 500,
                child: AppButton(
                  variant: AppButtonVariant.primary,

                  onPressed: () {
                    _login();
                  },
                  child: state.isLoading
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
                      : Text(context.l10n.login),
                ),
              ),
              // AppSeparator(direction: SeparatorDirection.horizontal),
              // SizedBox(
              //   width: 500,
              //   child: AppButton(
              //     variant: AppButtonVariant.secondary,

              //     onPressed: () {},
              //     child: state.isLoading
              //         ? SizedBox(
              //             width: 20,
              //             height: 20,
              //             child: CircularProgressIndicator(
              //               strokeWidth: 2,
              //               color: ShadTheme.of(
              //                 context,
              //               ).colorScheme.secondaryForeground,
              //             ),
              //           )
              //         : Text(context.l10n.loginWithGoogle),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  void _login() {
    ref
        .read(loginViewModelProvider.notifier)
        .login(email: emailController.text, password: passwordController.text);
  }
}
