import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/address_response.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/address_request.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/address_setting_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/address_setting_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/model/address.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AddressSetting extends ConsumerStatefulWidget {
  const AddressSetting({super.key});

  @override
  ConsumerState<AddressSetting> createState() => _AddressSettingState();
}

class _AddressSettingState extends ConsumerState<AddressSetting> {
  @override
  Widget build(BuildContext context) {
    // show an error toast when add/remove fails
    ref.listen(addressSettingViewModelProvider, (prev, next) {
      if (next.status == AddressSettingStatus.failure) {
        AppToast.error(
          context,
          title: apiErrorText(context.l10n, next.errorMessage),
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

    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.address,
        leading: const AppBackButton(),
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
      body: AppLoadingOverlay(
        isLoading: isSubmitting,
        child: addresses.isEmpty
            ? _EmptyAddresses(onAdd: isSubmitting ? null : _openAddAddress)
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
                        if (address.isDefault)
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
                        ShadTooltip(
                          builder: (_) => Text(l10n.delete_address),
                          child: ShadIconButton.ghost(
                            icon: const Icon(LucideIcons.trash2),
                            onPressed: isSubmitting
                                ? null
                                : () => _onRemove(address),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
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

    final request = await AppDialog.show<AddressRequest>(
      context: context,
      builder: (_) => _AddAddressDialog(initialIsDefault: isFirst),
    );

    if (request == null || !mounted) return;

    await ref
        .read(addressSettingViewModelProvider.notifier)
        .addAddress(request);
  }

  Future<void> _onRemove(AddressResponse address) async {
    final confirmed = await AppDialog.show<bool>(
      context: context,
      builder: (_) => _DeleteAddressDialog(address: address),
    );

    if (confirmed != true || !mounted) return;

    await ref
        .read(addressSettingViewModelProvider.notifier)
        .removeAddress(address.id);
  }
}

class _EmptyAddresses extends StatelessWidget {
  const _EmptyAddresses({required this.onAdd});

  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: [
          Text(l10n.no_address_yet),
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: onAdd,
            child: Text(l10n.add_address),
          ),
        ],
      ),
    );
  }
}

class _DeleteAddressDialog extends StatelessWidget {
  const _DeleteAddressDialog({required this.address});

  final AddressResponse address;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return ShadDialog.alert(
      title: Text(l10n.delete_address),
      description: Text(address.address),
      actions: [
        AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        AppButton(
          variant: AppButtonVariant.destructive,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.delete_address),
        ),
      ],
    );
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

  /// True while the search text no longer matches the picked suggestion.
  bool _pending = false;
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
        AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        AppButton(
          variant: AppButtonVariant.primary,
          // disabled until the search text is a picked suggestion
          enable: _selected != null && !_pending,
          onPressed: _submit,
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
            AppInputField(
              controller: _nameController,
              label: l10n.address_name_label,
              placeholder: l10n.address_name_hint,
            ),
            Material(
              type: MaterialType.transparency,
              child: AddressAutoCompleteSearch(
                onAddressSelected: (address) =>
                    setState(() => _selected = address),
                onPendingChanged: (pending) =>
                    setState(() => _pending = pending),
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
