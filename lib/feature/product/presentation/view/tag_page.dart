import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/tag_state.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/tag_view_model.dart';
import 'package:go_router/go_router.dart';

class TagPage extends ConsumerStatefulWidget {
  const TagPage({super.key});

  @override
  ConsumerState<TagPage> createState() => _TagPageState();
}

class _TagPageState extends ConsumerState<TagPage> {
  final nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tagViewModelProvider);

    _listenToTagState();

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  void _listenToTagState() {
    ref.listen(tagViewModelProvider, (previous, next) {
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
          SnackBar(
            content: Text(
              "Success create a new ${response.name} tag with status ${response.status}",
            ),
          ),
        );
        context.go('/home');
      }
    });
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Tag page"));
  }

  Widget _buildBody(TagState state) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildTextField(
              controller: nameController,
              label: "Name:",
              keyboardType: TextInputType.text,
            ),
            ElevatedButton(
              onPressed: state.status ==TagSubmitStatus.submitting ? null : _createTag,
              child: state.status == TagSubmitStatus.submitting
                  ? const CircularProgressIndicator()
                  : const Text("Create a Tag"),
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

  void _createTag() {
    ref
        .read(tagViewModelProvider.notifier)
        .createTag(name: nameController.text);
  }
}
