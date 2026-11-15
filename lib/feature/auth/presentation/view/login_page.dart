import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/login_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/login_view_model.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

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

    _listenToLoginState();

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Login Page"));
  }

  Widget _buildBody(LoginState state) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTextField(
              controller: emailController,
              label: "Email",
              keyboardType: TextInputType.emailAddress,
            ),
            _buildTextField(
              controller: passwordController,
              label: "Password",
              keyboardType: TextInputType.text,
              hideText: hidePassword,
              icon: IconButton(
                onPressed: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
                icon: Icon(
                  hidePassword ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: state.isLoading ? null : _login,
              child: state.isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool hideText = false,
    TextInputType keyboardType = TextInputType.text,
    Widget? icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: hideText,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        suffixIcon: icon,
      ),
    );
  }

  void _listenToLoginState() {
    ref.listen(loginViewModelProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
        //use whatever notif UI, or this default snackbar
      }

      final response = next.response;
      if (response != null && previous?.response == null) {
        //TODO: move to another view
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Welcome ${response.userInfoResponse.displayName}")),
        );
        context.go('/home');
      }
    });
  }

  void _login() {
    ref
        .read(loginViewModelProvider.notifier)
        .login(email: emailController.text, password: passwordController.text);
  }
}
