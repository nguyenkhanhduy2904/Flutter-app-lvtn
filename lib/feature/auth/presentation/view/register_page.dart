import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/register_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/register_view_model.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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
  bool loading = false;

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

    return Scaffold(body: _buildBody(state));
  }

  Widget _buildBody(RegisterState state) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300, maxHeight: 600),
        child: AppCard(
          title: SizedBox(
            width: double.infinity,
            child: Text("Register", textAlign: TextAlign.center),
          ),
          footer: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Already have an account?"),
                AppButton(
                  variant: AppButtonVariant.link,

                  enable: !loading,
                  onPressed: () {
                    // Navigate to register page
                    context.go("/login");
                  },
                  child: const Text(
                    "Login",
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
                label: "Email",
                placeholder: "Enter your email...",
                enable: !loading,
              ),
              SizedBox(height: 10),
              AppInputField(
                controller: passwordController,
                label: "Password",
                hideText: hidePassword,
                placeholder: "Enter your password",
                enable: !loading,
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
                label: "Confirm Password",
                hideText: hidePassword,
                placeholder: "Enter your password again",
                enable: !loading,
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
                label: "Display name",
                placeholder: "Enter a name for display...",
                enable: !loading,
              ),
              SizedBox(height: 10),

              SizedBox(
                width: 500,
                child: AppButton(
                  variant: AppButtonVariant.primary,

                  onPressed: () {
                    setState(() {
                      loading = !loading;
                    });
                  },
                  child: loading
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
                      : Text("Register"),
                ),
              ),
              AppSeparator(direction: SeparatorDirection.horizontal),
              SizedBox(
                width: 500,
                child: AppButton(
                  variant: AppButtonVariant.secondary,

                  onPressed: () {
                    setState(() {
                      loading = !loading;
                    });
                  },
                  child: loading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: ShadTheme.of(
                              context,
                            ).colorScheme.secondaryForeground,
                          ),
                        )
                      : Text("Continue with Google"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildBody(RegisterState state) {
  //   return Center(
  //     child: SingleChildScrollView(
  //       padding: const EdgeInsets.all(20),
  //       child: Column(
  //         children: [
  //           _buildTextField(
  //             controller: emailController,
  //             label: "Email",
  //             keyboardType: TextInputType.emailAddress,
  //           ),
  //           _buildTextField(
  //             controller: passwordController,
  //             label: "Password",
  //             keyboardType: TextInputType.text,
  //             hideText: hidePassword,
  //             icon: IconButton(
  //               onPressed: () {
  //                 setState(() {
  //                   hidePassword = !hidePassword;
  //                 });
  //               },
  //               icon: Icon(
  //                 hidePassword ? Icons.visibility : Icons.visibility_off,
  //               ),
  //             ),
  //           ),
  //           _buildTextField(
  //             controller: displayNameController,
  //             label: "Display Name",
  //             keyboardType: TextInputType.text,
  //           ),

  //           ElevatedButton(
  //             onPressed: state.isLoading ? null : _register,
  //             child: state.isLoading
  //                 ? const CircularProgressIndicator()
  //                 : const Text("Register"),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildTextField({
  //   required TextEditingController controller,
  //   required String label,
  //   bool hideText = false,
  //   TextInputType keyboardType = TextInputType.text,
  //   Widget? icon,
  // }) {
  //   return TextField(
  //     controller: controller,
  //     keyboardType: keyboardType,
  //     obscureText: hideText,
  //     decoration: InputDecoration(
  //       labelText: label,
  //       border: const OutlineInputBorder(),
  //       suffixIcon: icon,
  //     ),
  //   );
  // }

  // void _listenToRegisterState() {
  //   ref.listen(registerViewModelProvider, (previous, next) {
  //     if (next.errorMessage != null &&
  //         next.errorMessage != previous?.errorMessage) {
  //       ScaffoldMessenger.of(
  //         context,
  //       ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
  //       //use whatever notif UI, or this default snackbar
  //     }

  //     // final response = next.response;
  //     // if (response != null && previous?.response == null) {
  //     //   AppToast.success(
  //     //     context,
  //     //     "Welcome ${response.userInfoResponse.displayName} ",
  //     //   );
  //     //   //TODO: move to another view
  //     //   // ScaffoldMessenger.of(context).showSnackBar(
  //     //   //   SnackBar(content: Text("Welcome ${response.userInfoResponse.displayName}")),
  //     //   // );
  //     //   // context.go('/home');
  //     //   context.pop();
  //     // }
  //   });
  // }

  void _register() {
    ref
        .read(registerViewModelProvider.notifier)
        .register(
          email: emailController.text,
          password: passwordController.text,
          displayName: displayNameController.text,
        );
  }
}
