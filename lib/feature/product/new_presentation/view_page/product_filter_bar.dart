import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_multi_select.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';

/// Name and tag filter. Nothing is applied until [onSearch] is called, by the
/// button or the keyboard's search key.
class ProductFilterBar extends ConsumerStatefulWidget {
  const ProductFilterBar({
    super.key,
    required this.isLoading,
    required this.onSearch,
  });

  /// Blocks searching while a product request is running.
  final bool isLoading;
  final void Function(String? name, List<String> tagIds) onSearch;

  @override
  ConsumerState<ProductFilterBar> createState() => _ProductFilterBarState();
}

class _ProductFilterBarState extends ConsumerState<ProductFilterBar> {
  final _nameController = TextEditingController();
  Map<String, String> _selectedTags = {};

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.isLoading) return;

    final name = _nameController.text.trim();
    widget.onSearch(name.isEmpty ? null : name, _selectedTags.keys.toList());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          AppInputField(
            controller: _nameController,
            placeholder: l10n.filter_search_name,
            keyboardInputType: TextInputType.text,
            onSubmitted: (_) => _submit(),
          ),
          TagMultiSelect(
            placeholder: l10n.filter_all_tags,
            selected: _selectedTags,
            onChanged: (tags) => setState(() => _selectedTags = tags),
          ),
          AppButton(
            variant: AppButtonVariant.primary,
            enable: !widget.isLoading,
            onPressed: widget.isLoading ? null : _submit,
            child: Text(l10n.filter_search),
          ),
        ],
      ),
    );
  }
}
