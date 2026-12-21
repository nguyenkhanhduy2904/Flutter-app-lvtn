import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/address_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/address_request.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/address_setting_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/address_setting_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/model/address.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AddressSetting extends ConsumerStatefulWidget {
  const AddressSetting({super.key});

  @override
  ConsumerState<AddressSetting> createState() => _AddressSettingState();
}

class _AddressSettingState extends ConsumerState<AddressSetting> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  Widget build(BuildContext context) {
    // show an error toast when add/remove fails
    ref.listen(addressSettingViewModelProvider, (prev, next) {
      if (next.status == AddressSettingStatus.failure) {
        ShadToaster.of(context).show(
          ShadToast.destructive(description: Text(next.errorMessage ?? '')),
        );
      }
    });

    final isSubmitting = ref.watch(
      addressSettingViewModelProvider.select(
        (s) => s.status == AddressSettingStatus.submitting,
      ),
    );

    // select() so the page only rebuilds when addresses change
    final addresses = ref.watch(
      authViewModelProvider.select(
        (s) => s.userInfo?.addresses ?? const <AddressResponse>[],
      ),
    );

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.address,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: isSubmitting ? null : _openAddAddress,
              icon: const Icon(LucideIcons.plus),
            ),
          ),
        ],
      ),
      body: addresses.isEmpty
          ? Center(child: Text(l10n.no_address_yet))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: addresses.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final address = addresses[index];
                return ShadItem.outline(
                  title: Text(address.address),
                  description: Text(address.name),
                  actions: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (address.isDefault) // TODO: your real field name
                        ShadBadge(child: Text(l10n.default_label))
                      else
                        ShadTooltip(
                          builder: (_) => Text(l10n.set_as_default_address),
                          child: ShadIconButton.ghost(
                            icon: const Icon(LucideIcons.star),
                            onPressed: isSubmitting
                                ? null
                                : () => _onSetDefault(address),
                          ),
                        ),
                      ShadIconButton.ghost(
                        icon: const Icon(LucideIcons.trash2),
                        onPressed: isSubmitting
                            ? null
                            : () => _onRemove(address),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Future<void> _onSetDefault(AddressResponse address) async {
    await ref
        .read(addressSettingViewModelProvider.notifier)
        .setDefaultAddress(address.id);
  }

  Future<void> _openAddAddress() async {
    final isFirst =
        ref.read(authViewModelProvider).userInfo?.addresses.isEmpty ?? true;

    final request = await showShadDialog<AddressRequest>(
      context: context,
      builder: (_) => _AddAddressDialog(initialIsDefault: isFirst),
    );

    if (request == null || !mounted) return;

    await ref
        .read(addressSettingViewModelProvider.notifier)
        .addAddress(request);
  }

  Future<void> _onRemove(AddressResponse address) async {
    // TODO: optional confirm dialog first
    await ref
        .read(addressSettingViewModelProvider.notifier)
        .removeAddress(address.id);
  }
}

class _AddAddressDialog extends StatefulWidget {
  const _AddAddressDialog({required this.initialIsDefault});

  final bool initialIsDefault;

  @override
  State<_AddAddressDialog> createState() => _AddAddressDialogState();
}

class _AddAddressDialogState extends State<_AddAddressDialog> {
  final _nameController = TextEditingController();
  Address? _selected;
  late bool _isDefault = widget.initialIsDefault;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    final selected = _selected;
    if (selected == null) return;

    final label = _nameController.text.trim();
    Navigator.of(context).pop(
      AddressRequest(
        address: selected.fullAddress,
        longitude: selected.longitude,
        latitude: selected.latitude,
        // blank label falls back to the place name from the search
        name: label.isEmpty ? selected.name : label,
        isDefault: _isDefault,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ShadDialog(
      title: Text(l10n.add_address),
      description: Text(l10n.add_address_description),
      actions: [
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        ShadButton(
          // disabled until the user picks a suggestion
          onPressed: _selected == null ? null : _submit,
          child: Text(l10n.save),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            ShadInput(
              controller: _nameController,
              placeholder: Text(l10n.address_name_hint),
            ),
            Material(
              type: MaterialType.transparency,
              child: AddressAutoCompleteSearch(
                onAddressSelected: (address) =>
                    setState(() => _selected = address),
              ),
            ),
            ShadCheckbox(
              value: _isDefault,
              onChanged: (v) => setState(() => _isDefault = v),
              label: Text(l10n.set_as_default_address),
            ),
          ],
        ),
      ),
    );
  }
}
