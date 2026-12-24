import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/create_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/create_voucher_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/create_voucher_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/voucher/delivery_flat_discount_under_km.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/voucher/order_percentage_discount_voucher.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

// Dates are shown as day/month/year.
final _dateFormat = DateFormat('dd/MM/yyyy');

// Longest name or code the server accepts.
const int _kMaxTextLength = 255;

// the server stores max claim as a 32-bit integer
const int _kMaxClaimLimit = 2147483647;

// the server rejects a start that has passed, so "today" starts shortly
const Duration _kStartTodayDelay = Duration(minutes: 5);

/// Types the server can price, with the only target each one works with.
const Map<VoucherType, VoucherTarget> _kTargetByType = {
  VoucherType.PERCENTAGE_OFF_ORDER: VoucherTarget.ORDER,
  VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM: VoucherTarget.DELIVERY,
};

/// Fields sent by name; every other form value goes into `params`.
const Set<String> _kGeneralFields = {
  'name',
  'code',
  'maxClaim',
  'desc',
  'range',
  'type',
};

/// Admin screen with the form to create a voucher.
class CreateVoucherViewPage extends ConsumerStatefulWidget {
  const CreateVoucherViewPage({super.key});

  @override
  ConsumerState<CreateVoucherViewPage> createState() =>
      _CreateVoucherViewPageState();
}

class _CreateVoucherViewPageState extends ConsumerState<CreateVoucherViewPage> {
  // Text typed by the user, and the key used to validate and read the form.
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _codeController = TextEditingController();
  final _maxClaimController = TextEditingController();
  final _formKey = GlobalKey<ShadFormState>();

  // The chosen type decides which extra fields are shown.
  VoucherType? _voucherType;

  // Free the text controllers when the screen closes.
  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _codeController.dispose();
    _maxClaimController.dispose();
    super.dispose();
  }

  // True while the request is on its way to the server.
  bool get _isSubmitting =>
      ref.read(createVoucherViewModelProvider).createStatus ==
      CreateVoucherStatus.submitting;

  // Validates the form, builds the request and sends it.
  Future<void> _submit() async {
    if (_isSubmitting) return;

    final form = _formKey.currentState!;
    if (!form.saveAndValidate()) return;

    final values = form.value;
    final range = values['range'] as ShadDateTimeRange;
    final type = values['type'] as VoucherType;

    final request = CreateVoucherRequest(
      voucherName: (values['name'] as String).trim(),
      voucherType: type,
      voucherTarget: _kTargetByType[type]!,
      description: values['desc'] as String?,
      code: (values['code'] as String).trim(),
      startAt: _startAt(range.start!),
      endAt: _endAt(range.end!),
      maxClaim: int.parse((values['maxClaim'] as String).trim()),
      params: _buildParams(values),
    );

    await ref
        .read(createVoucherViewModelProvider.notifier)
        .createVoucher(request: request);
  }

  // Starting today means "a few minutes from now"; a later day starts at midnight.
  DateTime _startAt(DateTime day) {
    final now = DateTime.now();
    return DateUtils.isSameDay(day, now)
        ? now.add(_kStartTodayDelay)
        : DateUtils.dateOnly(day);
  }

  /// The last selected day counts in full.
  DateTime _endAt(DateTime day) =>
      DateTime(day.year, day.month, day.day, 23, 59, 59);

  // Collects the type's own fields (percentage, km, ...) and turns the text into numbers.
  Map<String, Object> _buildParams(Map<Object, dynamic> values) {
    final params = <String, Object>{};

    for (final entry in values.entries) {
      final key = entry.key.toString();
      if (_kGeneralFields.contains(key) || entry.value == null) continue;

      final value = entry.value.toString().trim().replaceAll(',', '.');
      if (value.isEmpty) continue;
      params[key] = int.tryParse(value) ?? double.tryParse(value) ?? value;
    }

    return params;
  }

  // Reacts to the result: close the screen on success, show the error on failure.
  void _onStateChanged(CreateVoucherState? previous, CreateVoucherState next) {
    if (next.createStatus == CreateVoucherStatus.success) {
      context.pop(true);
      AppToast.success(
        context,
        title: context.l10n.successCreateNewVoucher(
          '${next.response?.voucherName}',
        ),
      );
    }
    if (previous?.createStatus != CreateVoucherStatus.failure &&
        next.createStatus == CreateVoucherStatus.failure) {
      AppToast.error(
        context,
        title: context.l10n.errorCreatingVoucher,
        description: apiErrorText(context.l10n, next.errorMessage),
      );
    }
  }

  // Screen layout: the form, and the submit button fixed at the bottom.
  @override
  Widget build(BuildContext context) {
    ref.listen(createVoucherViewModelProvider, _onStateChanged);
    final isSubmitting =
        ref.watch(createVoucherViewModelProvider).createStatus ==
        CreateVoucherStatus.submitting;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.createVoucher,
        leading: const AppBackButton(),
      ),
      body: AppLoadingOverlay(
        isLoading: isSubmitting,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ShadForm(
              key: _formKey,
              // without this, fields of a previous type are still submitted
              clearValueOnUnregister: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  _GeneralFields(
                    nameController: _nameController,
                    codeController: _codeController,
                    maxClaimController: _maxClaimController,
                    descController: _descController,
                  ),
                  _TypeFields(
                    type: _voucherType,
                    onChanged: (type) => setState(() => _voucherType = type),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            variant: AppButtonVariant.primary,
            enable: !isSubmitting,
            onPressed: isSubmitting ? null : _submit,
            child: Text(l10n.submit),
          ),
        ),
      ),
    );
  }
}

/// Name, code, claim limit, description and dates.
class _GeneralFields extends StatelessWidget {
  const _GeneralFields({
    required this.nameController,
    required this.codeController,
    required this.maxClaimController,
    required this.descController,
  });

  final TextEditingController nameController;
  final TextEditingController codeController;
  final TextEditingController maxClaimController;
  final TextEditingController descController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = DateUtils.dateOnly(DateTime.now());

    // Shared check for name and code: not empty and not too long.
    String? validateText(String? value, String emptyMessage) {
      final text = value?.trim() ?? '';
      if (text.isEmpty) return emptyMessage;
      if (text.length > _kMaxTextLength) return l10n.voucher_text_too_long;
      return null;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        AppInputField(
          id: 'name',
          controller: nameController,
          label: l10n.voucherName,
          validator: (v) => validateText(v, l10n.voucher_name_required),
        ),
        AppInputField(
          id: 'code',
          controller: codeController,
          label: l10n.voucherCode,
          validator: (v) => validateText(v, l10n.voucher_code_required),
        ),
        AppInputField(
          id: 'maxClaim',
          controller: maxClaimController,
          label: l10n.maxClaim,
          keyboardInputType: TextInputType.number,
          validator: (v) {
            if (v == null || v.trim().isEmpty) {
              return l10n.voucher_max_claim_required;
            }
            final parsed = int.tryParse(v.trim());
            if (parsed == null || parsed <= 0 || parsed > _kMaxClaimLimit) {
              return l10n.voucher_max_claim_invalid;
            }
            return null;
          },
        ),
        ShadTextareaFormField(
          id: 'desc',
          placeholder: Text(l10n.voucherDescription),
          controller: descController,
        ),
        ShadDateRangePickerFormField(
          id: 'range',
          // the default width is too narrow for two full dates
          width: double.infinity,
          formatDateRange: (range) => [range.start, range.end]
              .map((day) => day == null ? '' : _dateFormat.format(day))
              .join(' – '),
          // Days before today cannot be picked.
          selectableDayPredicate: (day) => !day.isBefore(today),
          validator: (v) {
            if (v == null || v.start == null || v.end == null) {
              return l10n.voucher_dates_required;
            }
            return null;
          },
        ),
      ],
    );
  }
}

/// The type, the target it implies and the type's own parameters.
class _TypeFields extends StatelessWidget {
  const _TypeFields({required this.type, required this.onChanged});

  final VoucherType? type;
  final ValueChanged<VoucherType?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);
    final target = _kTargetByType[type];

    // Translated name of each type.
    String typeLabel(VoucherType value) => switch (value) {
      VoucherType.FIXED_OFF_ORDER => l10n.voucher_type_fixed_off_order,
      VoucherType.PERCENTAGE_OFF_ORDER =>
        l10n.voucher_type_percentage_off_order,
      VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM =>
        l10n.voucher_type_delivery_flat_under_km,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        AppSingleSelect<VoucherType>(
          id: 'type',
          label: l10n.voucherType,
          placeholder: l10n.voucher_type_required,
          options: [
            for (final value in _kTargetByType.keys)
              AppSelectOption(value: value, label: typeLabel(value)),
          ],
          validator: (v) => v == null ? l10n.voucher_type_required : null,
          onChanged: onChanged,
        ),
        // The target follows from the type, so it is only shown, not chosen.
        if (target != null)
          Text(
            '${l10n.target}: ${switch (target) {
              VoucherTarget.ORDER => l10n.voucher_target_order,
              VoucherTarget.DELIVERY => l10n.voucher_target_delivery,
            }}',
            style: theme.textTheme.muted,
          ),
        // Extra fields for the chosen type.
        if (type == VoucherType.PERCENTAGE_OFF_ORDER)
          const OrderPercentageDiscountVoucher(),
        if (type == VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM)
          const DeliveryFlatDiscountUnderKm(),
      ],
    );
  }
}
