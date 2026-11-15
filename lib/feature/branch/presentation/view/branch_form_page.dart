// lib/feature/branch/presentation/page/branch_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/request/update_branch_request.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/component/app_drop_down.dart';

import 'package:restaurant_app_fe/share/ui/component/app_multi_select.dart';

import 'package:restaurant_app_fe/share/ui/component/app_radio_option.dart';
import 'package:restaurant_app_fe/share/ui/component/app_switch_tile.dart';
import 'package:restaurant_app_fe/share/ui/component/app_text_field.dart';

class BranchFormPage extends ConsumerStatefulWidget {
  const BranchFormPage({super.key, this.branch});

  final BranchInfoResponse? branch; // null = create mode

  @override
  ConsumerState<BranchFormPage> createState() => _BranchFormPageState();
}

class _BranchFormPageState extends ConsumerState<BranchFormPage> {
  late final nameController = TextEditingController(
    text: widget.branch?.name ?? '',
  );
  late final addressController = TextEditingController(
    text: widget.branch?.address ?? '',
  );
  late final longitudeController = TextEditingController(
    text: widget.branch?.longitude.toString() ?? '',
  );
  late final latitudeController = TextEditingController(
    text: widget.branch?.latitude.toString() ?? '',
  );

  late BranchStatus? status = widget.branch?.status; // edit mode only
  bool changeProducts = false; // edit mode only
  bool haveEveryProduct = true;
  final Set<String> excludedProductIds = {};

  String? nameError;
  String? longitudeError;
  String? latitudeError;

  bool get isEditing => widget.branch != null;

  bool get showProducts => !isEditing || changeProducts;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(branchViewModelProvider.notifier).loadFormData();
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    longitudeController.dispose();
    latitudeController.dispose();
    super.dispose();
  }

  void _listenToState() {
    ref.listen(branchViewModelProvider, (previous, next) {
      if (next.status == BranchSubmitStatus.success &&
          previous?.status != BranchSubmitStatus.success) {
        context.pop(true); // tell the list page to reload
      }
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }
    });
  }

  bool _validate() {
    final lng = double.tryParse(longitudeController.text.trim());
    final lat = double.tryParse(latitudeController.text.trim());

    setState(() {
      nameError = nameController.text.trim().isEmpty
          ? 'Name is required'
          : null;
      longitudeError = lng == null ? 'Enter a valid number' : null;
      latitudeError = lat == null ? 'Enter a valid number' : null;
    });

    return nameError == null && longitudeError == null && latitudeError == null;
  }

  void _submit() {
    if (!_validate()) return;

    final name = nameController.text.trim();
    final address = addressController.text.trim();
    final longitude = double.parse(longitudeController.text.trim());
    final latitude = double.parse(latitudeController.text.trim());
    final vm = ref.read(branchViewModelProvider.notifier);

    if (isEditing) {
      vm.updateBranch(
        id: widget.branch!.id,
        name: name,
        address: address,
        longitude: longitude,
        latitude: latitude,
        status: status,
        // null = "don't touch the product rows"
        haveEveryProduct: showProducts ? haveEveryProduct : null,
        excludedProductIds: showProducts && !haveEveryProduct
            ? excludedProductIds
            : null,
      );
    } else {
      vm.createBranch(
        name: name,
        address: address,
        longitude: longitude,
        latitude: latitude,
        haveEveryProduct: haveEveryProduct,
        excludedProductIds: haveEveryProduct ? null : excludedProductIds,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(branchViewModelProvider);
    _listenToState();

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit branch' : 'Create branch')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            AppTextField(
              label: 'Name',
              controller: nameController,
              errorText: nameError,
            ),
            AppTextField(label: 'Address', controller: addressController),
            AppTextField(
              label: 'Longitude',
              controller: longitudeController,
              errorText: longitudeError,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
            ),
            AppTextField(
              label: 'Latitude',
              controller: latitudeController,
              errorText: latitudeError,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
            ),

            if (isEditing)
              AppDropdown<BranchStatus>(
                label: 'Status',
                items: BranchStatus.values,
                itemLabel: (s) => s.name,
                value: status,
                onChanged: (v) => setState(() => status = v),
              ),

            if (isEditing)
              AppSwitchTile(
                title: 'Change product availability',
                subtitle: 'Leave off to keep the current products as they are',
                value: changeProducts,
                onChanged: (v) => setState(() => changeProducts = v),
              ),

            if (showProducts) ...[
              AppRadioGroup<bool>(
                title: 'Product availability',
                value: haveEveryProduct,
                options: const [
                  AppRadioOption(value: true, label: 'All products'),
                  AppRadioOption(
                    value: false,
                    label: 'All products except...',
                    subtitle: 'Choose the products this branch does not sell',
                  ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    haveEveryProduct = v;
                    if (v) excludedProductIds.clear();
                  });
                },
              ),
              if (!haveEveryProduct)
                AppMultiSelect(
                  title: 'Excluded products',
                  items: state.products,
                  selectedIds: excludedProductIds,
                  idOf: (p) => p.id,
                  labelOf: (p) => p.name,
                  onChanged: (ids) => setState(
                    () => excludedProductIds
                      ..clear()
                      ..addAll(ids),
                  ),
                ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: isEditing ? 'Save changes' : 'Create branch',
            isLoading: state.status == BranchSubmitStatus.submitting,
            onPressed: _submit,
          ),
        ),
      ),
    );
  }
}
