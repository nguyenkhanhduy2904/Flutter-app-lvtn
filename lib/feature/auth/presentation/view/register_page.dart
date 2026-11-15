import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/register_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/register_view_model.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final displayNameController = TextEditingController();

  // final emailController =TextEditingController();
  // final emailController =TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    displayNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registerViewModelProvider);

    _listenToRegisterState();

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Register"));
  }

  Widget _buildBody(RegisterState state) {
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
            _buildTextField(
              controller: displayNameController,
              label: "Display Name",
              keyboardType: TextInputType.text,
            ),

            ElevatedButton(
              onPressed: state.isLoading ? null : _register,
              child: state.isLoading
                  ? const CircularProgressIndicator()
                  : const Text("Register"),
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

  void _listenToRegisterState() {
    ref.listen(registerViewModelProvider, (previous, next) {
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
