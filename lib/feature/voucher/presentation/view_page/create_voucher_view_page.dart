import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/create_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/create_voucher_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/create_voucher_view_model.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/voucher/delivery_flat_discount_under_km.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/voucher/order_percentage_discount_voucher.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class CreateVoucherViewPage extends ConsumerStatefulWidget {
  const CreateVoucherViewPage({super.key});

  @override
  ConsumerState<CreateVoucherViewPage> createState() =>
      _CreateVoucherViewPageState();
}

class _CreateVoucherViewPageState extends ConsumerState<CreateVoucherViewPage> {
  final voucherNameController = TextEditingController();
  final voucherDescController = TextEditingController();
  final voucherCodeController = TextEditingController();
  final maxClaimController = TextEditingController();

  ShadDateTimeRange? range;
  VoucherType? voucherType;

  final formKey = GlobalKey<ShadFormState>();

  @override
  Widget build(BuildContext context) {
    ref.listen(createVoucherViewModelProvider, (previous, next) {
      if (next.createStatus == CreateVoucherStatus.success) {
        context.pop(true);
        AppToast.success(
          context,
          title: context.l10n.successCreateNewVoucher('${next.response?.voucherName}'),
        );
      }
      if (previous?.createStatus != CreateVoucherStatus.failure &&
          next.createStatus == CreateVoucherStatus.failure) {
        AppToast.error(
          context,
          title: context.l10n.errorCreatingVoucher,
          description: next.errorMessage,
        );
      }
    });

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.createVoucher),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ShadForm(
            key: formKey,
            child: Column(
              children: [_buildGeneralForm(), _buildDynamicParamSection()],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubmit(),
    );
  }

  Widget _buildGeneralForm() {
    return Column(
      children: [
        AppInputField(
          id: "name",
          controller: voucherNameController,
          label: context.l10n.voucherName,
          validator: (v) {
            if (v == null || v.isEmpty) {
              return "Please enter a name";
            }
            return null;
          },
        ),

        AppInputField(
          id: "code",
          controller: voucherCodeController,
          label: context.l10n.voucherCode,
          validator: (v) {
            if (v == null || v.isEmpty) {
              return "Please enter a code";
            }
            return null;
          },
        ),
        AppInputField(
          id: "maxClaim",
          controller: maxClaimController,
          label: context.l10n.maxClaim,
          keyboardInputType: TextInputType.numberWithOptions(
            signed: false,
            decimal: false,
          ),
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return "Max claim is required"; // Or return null if optional
            }
            final parsed = int.tryParse(v.trim());
            if (parsed == null) {
              return "Please enter a valid value";
            }
            if (parsed <= 0) {
              return "Max claim must be greater than 0";
            }
            return null; // Valid!
          },
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ShadTextareaFormField(
            id: "desc",
            placeholder: Text(context.l10n.voucherDescription),
            controller: voucherDescController,
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ShadDateRangePickerFormField(
            id: 'range',
            initialValue: range,
            onChanged: (r) {
              setState(() {
                range = r;
              });
            },
            validator: (v) {
              if (v == null || v.start == null || v.end == null) {
                return 'Please select both start and end dates';
              }
              return null;
            },
          ),
        ),
        AppSingleSelect(
          id: "type",
          label: context.l10n.voucherType,
          options: [
            for (final type in VoucherType.values)
              AppSelectOption(value: type, label: type.name),
          ],
          onChanged: (type) {
            setState(() {
              voucherType = type;
            });
          },
        ),
        AppSingleSelect(
          id: "target",
          label: context.l10n.target,
          options: [
            for (final target in VoucherTarget.values)
              AppSelectOption(value: target, label: target.name),
          ],
        ),
      ],
    );
  }

  Widget _buildDynamicParamSection() {
    if (voucherType == VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM) {
      return DeliveryFlatDiscountUnderKm();
    }
    if (voucherType == VoucherType.PERCENTAGE_OFF_ORDER) {
      return OrderPercentageDiscountVoucher();
    } else {
      return SizedBox.shrink();
    }
  }

  void _submit() async {
    if (!formKey.currentState!.saveAndValidate()) return;
    final values = formKey.currentState!.value;
    final voucherName = values["name"];
    final code = values["code"];
    final desc = values["desc"];
    final maxClaim = int.parse(values["maxClaim"].toString());

    final range = values["range"] as ShadDateTimeRange;

    final startAt = range.start;
    if (startAt == null) {
      return;
    }
    final endAt = range.end;
    if (endAt == null) {
      return;
    }

    final target = values["target"] as VoucherTarget;
    final type = values["type"] as VoucherType;

    final request = CreateVoucherRequest(
      voucherName: voucherName,
      voucherType: type,
      voucherTarget: target,
      description: desc,
      code: code,
      startAt: startAt,
      endAt: endAt,
      maxClaim: maxClaim,
      params: buildParams(),
    );

    final vm = ref.read(createVoucherViewModelProvider.notifier);

    await vm.createVoucher(request: request);
  }

  Map<String, Object> buildParams() {
    const generalFields = {
      'name',
      'code',
      'maxClaim',
      'desc',
      'range',
      'type',
      'target',
    };
    final values = formKey.currentState!.value;
    final params = <String, Object>{};

    for (final e in values.entries) {
      if (generalFields.contains(e.key.toString())) {
        continue;
      }

      if (e.value == null) {
        continue;
      }
      final value = e.value.toString().trim().replaceAll(",", ".");
      if (value.isEmpty) {
        continue;
      }
      params[e.key.toString()] =
          int.tryParse(value) ?? double.tryParse(value) ?? value;
    }

    return params;
  }

  Widget _buildSubmit() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: AppButton(
            variant: AppButtonVariant.primary,
            onPressed: _submit,
            child: Text(context.l10n.submit),
          ),
        ),
      ),
    );
  }

  
}
