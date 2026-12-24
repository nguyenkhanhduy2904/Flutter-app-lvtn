import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/state/address_autocomplete_state.dart';
import 'package:restaurant_app_fe/feature/address/presentation/view_model/address_auto_complete_view_model.dart';
import 'package:restaurant_app_fe/share/model/address.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AddressAutoCompleteSearch extends ConsumerStatefulWidget {
  const AddressAutoCompleteSearch({
    super.key,
    required this.onAddressSelected,
    this.label,
    this.initialText,
    this.errorText,
    this.onPendingChanged,
  });

  final ValueChanged<Address> onAddressSelected;

  /// Defaults to the delivery address label.
  final String? label;
  final String? initialText;
  final String? errorText;

  /// True while the field holds text that was not picked from the list.
  final ValueChanged<bool>? onPendingChanged;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddressAutoCompleteSearchState();
}

class _AddressAutoCompleteSearchState
    extends ConsumerState<AddressAutoCompleteSearch> {
  final textSearchController = TextEditingController();
  final focusNode = FocusNode();

  /// The text of the address currently in use.
  late String _selected = widget.initialText ?? '';

  bool get _pending => textSearchController.text.trim() != _selected.trim();

  @override
  void initState() {
    super.initState();
    textSearchController.text = widget.initialText ?? '';
    focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    setState(() {});
  }

  void _onChanged(String query) {
    ref
        .read(addressAutocompleteViewModelProvider.notifier)
        .onQueryChanged(query);
    setState(() {});
    widget.onPendingChanged?.call(_pending);
  }

  void _clear() {
    textSearchController.clear();
    _onChanged('');
    focusNode.requestFocus();
  }

  void _select(Address address) {
    _selected = address.fullAddress;
    textSearchController.text = address.fullAddress;
    focusNode.unfocus();
    widget.onPendingChanged?.call(false);
    widget.onAddressSelected(address);
  }

  @override
  void dispose() {
    focusNode.removeListener(_onFocusChanged);
    textSearchController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(addressAutocompleteViewModelProvider);
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppInputField(
          label: widget.label ?? l10n.address_label,
          controller: textSearchController,
          focusNode: focusNode,
          placeholder: l10n.address_search_hint,
          onChanged: _onChanged,
          errorText: !focusNode.hasFocus && _pending
              ? l10n.address_pick_suggestion
              : widget.errorText,
          leadingIcon: const Icon(LucideIcons.mapPin, size: 16),
          trailingIcon: textSearchController.text.isEmpty
              ? null
              : ShadIconButton.ghost(
                  width: 24,
                  height: 24,
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    LucideIcons.x,
                    size: 16,
                    semanticLabel: l10n.address_clear,
                  ),
                  onPressed: _clear,
                ),
        ),
        if (focusNode.hasFocus &&
            state.status != AddressSearchStatus.initial) ...[
          const SizedBox(height: 4),
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.card,
              border: Border.all(color: theme.colorScheme.border),
              borderRadius: theme.radius,
            ),
            child: _buildSuggestions(state),
          ),
        ],
      ],
    );
  }

  Widget _buildSuggestions(AddressAutocompleteState state) {
    switch (state.status) {
      case AddressSearchStatus.initial:
        return const SizedBox.shrink();

      case AddressSearchStatus.loading:
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        );

      case AddressSearchStatus.failure:
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Text(context.l10n.address_search_failed),
        );

      case AddressSearchStatus.success:
        if (state.addresses.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Text(context.l10n.noAddressesFound),
          );
        }

        return ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 240),
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            children: [
              for (final address in state.addresses)
                InkWell(
                  onTap: () => _select(address),
                  child: ShadItem(
                    media: const Icon(LucideIcons.mapPin, size: 16),
                    title: Text(address.name),
                    description: Text(address.fullAddress),
                  ),
                ),
            ],
          ),
        );
    }
  }
}
