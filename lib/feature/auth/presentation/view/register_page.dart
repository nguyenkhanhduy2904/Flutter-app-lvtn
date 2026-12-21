import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/register_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/register_view_model.dart';
import 'package:go_router/go_router.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final displayNameController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // final emailController =TextEditingController();
  // final emailController =TextEditingController();

  bool hidePassword = true;
  // bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    displayNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registerViewModelProvider);

    // _listenToRegisterState();

    ref.listen(authViewModelProvider, (previous, next) {
      if (previous?.authStatus != AuthStatus.authenticate &&
          next.authStatus == AuthStatus.authenticate) {
        context.go('/customer-home');
      }
    });
    ref.listen(registerViewModelProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
       AppToast.error(context, title: next.errorMessage ?? "Something when wrong"); // your toast API
      }
    });

    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(child: _buildBody(state))),
    );
  }

  Widget _buildBody(RegisterState state) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300, maxHeight: 600),
        child: AppCard(
          title: SizedBox(
            width: double.infinity,
            child: Text(context.l10n.register, textAlign: TextAlign.center),
          ),
          footer: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.alreadyHaveAnAccount),
                AppButton(
                  variant: AppButtonVariant.link,

                  enable: !state.isLoading,
                  onPressed: () {
                    // Navigate to register page
                    context.go("/login");
                  },
                  child: Text(
                    context.l10n.login,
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
              AppInputField(
                controller: confirmPasswordController,
                label: context.l10n.confirmPassword,
                hideText: hidePassword,
                placeholder: "Enter your password again",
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
              AppInputField(
                controller: displayNameController,
                label: context.l10n.displayname,
                placeholder: "Enter a name for display...",
                enable: !state.isLoading,
              ),
              SizedBox(height: 10),

              SizedBox(
                width: 500,
                child: AppButton(
                  variant: AppButtonVariant.primary,

                  onPressed: () {
                    _register();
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
                      : Text(context.l10n.register),
                ),
              ),
              // AppSeparator(direction: SeparatorDirection.horizontal),
              // SizedBox(
              //   width: 500,
              //   child: AppButton(
              //     variant: AppButtonVariant.secondary,

              //     onPressed: () {
              //       // setState(() {
              //       //   loading = !loading;
              //       // });
              //     },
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
              //         : Text(context.l10n.continueWithGoogle),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  void _register() {
    if (passwordController.text != confirmPasswordController.text) {
      AppToast.error(
        context,
        title: context.l10n.passwordAndConfirmedPassword,
      );
      return;
    }
    ref
        .read(registerViewModelProvider.notifier)
        .register(
          email: emailController.text,
          password: passwordController.text,
          displayName: displayNameController.text,
        );
  }
}
