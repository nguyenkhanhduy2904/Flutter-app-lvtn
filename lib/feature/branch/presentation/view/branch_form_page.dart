import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/model/address.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// The backend's limit for both name and address.
const int _kMaxLength = 255;

class BranchFormPage extends ConsumerStatefulWidget {
  const BranchFormPage({super.key, this.branch});

  final BranchInfoResponse? branch; // null = create mode

  @override
  ConsumerState<BranchFormPage> createState() => _BranchFormPageState();
}

class _BranchFormPageState extends ConsumerState<BranchFormPage> {
  final _formKey = GlobalKey<ShadFormState>();

  late final _nameController = TextEditingController(text: widget.branch?.name);
  late final _longitudeController = TextEditingController(
    text: widget.branch?.longitude.toString(),
  );
  late final _latitudeController = TextEditingController(
    text: widget.branch?.latitude.toString(),
  );

  // the address and coordinates that will be saved
  late String? _address = widget.branch?.address;
  late double? _longitude = widget.branch?.longitude;
  late double? _latitude = widget.branch?.latitude;

  /// The address field holds text that was not picked from the list.
  bool _addressPending = false;
  String? _addressError;

  @override
  void dispose() {
    _nameController.dispose();
    _longitudeController.dispose();
    _latitudeController.dispose();
    super.dispose();
  }

  void _onAddressSelected(Address address) {
    setState(() {
      _address = address.fullAddress;
      _longitude = address.longitude;
      _latitude = address.latitude;
      _addressError = null;
      _longitudeController.text = address.longitude.toString();
      _latitudeController.text = address.latitude.toString();
    });
  }

  String? _checkAddress() {
    final address = _address;
    if (address == null || _addressPending) {
      return context.l10n.address_pick_suggestion;
    }
    if (address.length > _kMaxLength) {
      return context.l10n.branch_address_too_long;
    }
    return null;
  }

  Future<void> _submit() async {
    final addressError = _checkAddress();
    setState(() => _addressError = addressError);

    final form = _formKey.currentState!;
    if (!form.saveAndValidate() || addressError != null) return;

    final name = _nameController.text.trim();
    final branch = widget.branch;
    final vm = ref.read(branchViewModelProvider.notifier);

    if (branch == null) {
      await vm.createBranch(
        name: name,
        address: _address!,
        longitude: _longitude!,
        latitude: _latitude!,
      );
    } else {
      await vm.updateBranch(
        id: branch.id,
        name: name,
        address: _address,
        longitude: _longitude,
        latitude: _latitude,
        status: form.value['branch-status'] as BranchStatus?,
      );
    }
    if (!mounted) return;

    final l10n = context.l10n;
    switch (ref.read(branchViewModelProvider).status) {
      case BranchSubmitStatus.success:
        AppToast.success(
          context,
          title: branch == null ? l10n.branch_created : l10n.branch_updated,
        );
        Navigator.of(context).pop(true);
      // the page stays open, so the input is not lost
      case BranchSubmitStatus.failure:
        AppToast.error(context, title: l10n.branch_save_failed);
      case BranchSubmitStatus.idle:
      case BranchSubmitStatus.submitting:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchViewModelProvider);
    final l10n = context.l10n;
    final branch = widget.branch;
    final isEditing = branch != null;

    return Scaffold(
      appBar: AppAppBar(
        title: isEditing ? l10n.branch_update_title : l10n.branch_create_title,
        leading: const AppBackButton(),
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == BranchSubmitStatus.submitting,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AppForm(
            formKey: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                AppInputField(
                  id: 'branch-name',
                  label: l10n.name,
                  controller: _nameController,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(_kMaxLength),
                  ],
                  validator: (value) => (value ?? '').trim().isEmpty
                      ? context.l10n.create_name_required
                      : null,
                ),
                AddressAutoCompleteSearch(
                  label: l10n.address,
                  initialText: branch?.address,
                  errorText: _addressError,
                  onAddressSelected: _onAddressSelected,
                  onPendingChanged: (pending) => setState(() {
                    _addressPending = pending;
                    _addressError = null;
                  }),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Expanded(
                      child: AppInputField(
                        label: l10n.longitude,
                        controller: _longitudeController,
                        enable: false,
                      ),
                    ),
                    Expanded(
                      child: AppInputField(
                        label: l10n.latitude,
                        controller: _latitudeController,
                        enable: false,
                      ),
                    ),
                  ],
                ),
                if (isEditing)
                  AppSingleSelect<BranchStatus>(
                    id: 'branch-status',
                    label: l10n.status,
                    options: [
                      AppSelectOption(
                        value: BranchStatus.ACTIVE,
                        label: l10n.active2,
                      ),
                      AppSelectOption(
                        value: BranchStatus.INACTIVE,
                        label: l10n.inactive2,
                      ),
                    ],
                    initialValue: branch.status,
                  ),
                AppButton(
                  variant: AppButtonVariant.primary,
                  onPressed: _submit,
                  child: Text(
                    isEditing ? l10n.saveChanges : l10n.tag_create_submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
