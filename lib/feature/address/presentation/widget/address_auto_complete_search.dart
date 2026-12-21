import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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
    this.initialText,
  });

  final ValueChanged<Address> onAddressSelected;
  final String? initialText;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddressAutoCompleteSearchState();
}

class _AddressAutoCompleteSearchState
    extends ConsumerState<AddressAutoCompleteSearch> {
  final textSearchController = TextEditingController();
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    textSearchController.text = widget.initialText ?? '';
    focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    focusNode.removeListener(_onFocusChanged);
    textSearchController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(addressAutocompleteViewModelProvider);
    final vm = ref.read(addressAutocompleteViewModelProvider.notifier);

    return Column(
      children: [
        AppInputField(
          controller: textSearchController,
          focusNode: focusNode,
          placeholder: "Enter Adddress...",
          onChanged: vm.onQueryChanged,
        ),
        if (focusNode.hasFocus) ...[
          const SizedBox(height: 4),
          _buildSuggestions(state),
        ],
      ],
    );
  }

  Widget _buildSuggestions(AddressAutocompleteState state) {
    switch (state.status) {
      case AddressSearchStatus.initial:
        return SizedBox.shrink();

      case AddressSearchStatus.loading:
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Center(child: CircularProgressIndicator()),
        );

      case AddressSearchStatus.failure:
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Text(state.errorMessage ?? 'Something went wrong.'),
        );

      case AddressSearchStatus.success:
        if (state.addresses.isEmpty) {
          return Padding(
            padding: EdgeInsets.all(12),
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
                  onTap: () {
                    textSearchController.text = address.fullAddress;
                    // vm.clearSearch();
                    focusNode.unfocus();
                    widget.onAddressSelected(address);
                  },
                  child: ShadItem(
                    title: Text(address.name),
                    description: Text(
                      address.fullAddress,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
    }
  }
}
