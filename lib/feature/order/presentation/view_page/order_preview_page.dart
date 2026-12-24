import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/cart_item_response_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_error_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_voucher_dto.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_history_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_preview_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/preview_messages.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/vn_pay_web_view_page.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/choose_voucher_view_model.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/my_voucher_list_view_model.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/validator/phone_validators.dart';

class OrderPreviewPage extends ConsumerStatefulWidget {
  const OrderPreviewPage({super.key, required this.initialRequest});

  final OrderPreviewRequest initialRequest;

  @override
  ConsumerState<OrderPreviewPage> createState() => _OrderPreviewPageState();
}

class _OrderPreviewPageState extends ConsumerState<OrderPreviewPage> {
  final phoneController = TextEditingController();
  final _phoneFocus = FocusNode();
  _PhoneError? _phoneError;
  bool _addressPending = false;
  PaymentMethod _paymentMethod = PaymentMethod.COD;

  @override
  void initState() {
    super.initState();
    phoneController.text = widget.initialRequest.phone ?? "";
    _phoneError = _checkPhone(phoneController.text);
    _phoneFocus.addListener(_onPhoneFocusChanged);

    Future.microtask(() {
      final vm = ref.read(orderPreviewViewModelProvider.notifier);

      vm.previewOrder(widget.initialRequest);
      vm.loadBranches();
    });
  }

  @override
  void dispose() {
    _phoneFocus.removeListener(_onPhoneFocusChanged);
    _phoneFocus.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void _onPhoneFocusChanged() {
    if (!_phoneFocus.hasFocus) _applyPhone();
  }

  _PhoneError? _checkPhone(String input) {
    if (input.trim().isEmpty) return _PhoneError.required;
    return normalizeVnPhone(input) == null ? _PhoneError.invalid : null;
  }

  /// Sends the typed number to the view model only when it is a valid one.
  /// Returns true when the preview already uses what is in the field.
  bool _applyPhone() {
    final error = _checkPhone(phoneController.text);
    setState(() => _phoneError = error);
    if (error != null) return false;

    final phone = normalizeVnPhone(phoneController.text)!;
    phoneController.text = phone; // show the normalized value

    final current = ref.read(orderPreviewViewModelProvider).request?.phone;
    if (current != null && normalizeVnPhone(current) == phone) return true;

    ref.read(orderPreviewViewModelProvider.notifier).updatePhone(phone);
    return false;
  }

  void _refreshAfterOrder() {
    ref.read(orderHistoryViewModelProvider.notifier).getOrders();
    final vouchers = ref.read(myVoucherListViewModelProvider);
    ref
        .read(myVoucherListViewModelProvider.notifier)
        .getMyVouchers(vouchers.status);
  }

  /// The order already exists, so however the payment page is closed, show the
  /// order: its page loads the real payment status from the server.
  Future<void> _payOnline(String paymentUrl, String orderId) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => VnPayWebViewPage(paymentUrl: paymentUrl),
      ),
    );
    if (!mounted) return;

    _refreshAfterOrder();

    // home goes underneath, so Back from the order returns there
    final router = GoRouter.of(context);
    router.go('/customer-home');
    router.push('/order/$orderId');
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(orderPreviewViewModelProvider, (previous, next) {
      if (previous?.submitStatus != OrderSubmitStatus.failure &&
          next.submitStatus == OrderSubmitStatus.failure) {
        // the request may have reached the server, so point to the history
        AppToast.error(context, title: context.l10n.preview_order_failed);
        return;
      }

      if (previous?.submitStatus != OrderSubmitStatus.success &&
          next.submitStatus == OrderSubmitStatus.success) {
        final response = next.submitResponse;

        if (response == null) return;

        ref.read(cartViewModelProvider.notifier).clear();

        if (response.vnpayUrl != null) {
          _payOnline(response.vnpayUrl!, response.orderId);
          return;
        }

        // COD flow
        AppToast.success(
          context,
          title: context.l10n.createOrderSuccessOrder(response.orderId),
        );
        _refreshAfterOrder();

        context.go("/customer-home");
      }
    });

    final state = ref.watch(orderPreviewViewModelProvider);
    final vm = ref.read(orderPreviewViewModelProvider.notifier);
    final response = state.response;
    final isLoading =
        state.loadStatus == OrderPreviewLoadStatus.initial ||
        state.loadStatus == OrderPreviewLoadStatus.loading;
    // stays true after success: the order exists, even if this page is still up
    final isOrdering = _isOrdering(state);
    final canPlaceOrder =
        !isOrdering &&
        state.loadStatus == OrderPreviewLoadStatus.success &&
        (response?.readyToPlaceOrder ?? false) &&
        _phoneError == null &&
        !_addressPending;

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.preview, leading: AppBackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        // nothing can be edited once the order is on its way
        child: AbsorbPointer(
          absorbing: isOrdering,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // no edits while a preview is running, so requests don't overlap
              AbsorbPointer(
                absorbing: isLoading,
                child: _buildDeliverySection(state, vm, isLoading),
              ),
              const SizedBox(height: 10),
              _buildBody(state, vm, isLoading),
              const SizedBox(height: 10),
              _buildVoucherSection(state, vm, isLoading),
              const SizedBox(height: 10),
              _buildPaymentSection(),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _placeOrderBar(
        canPlaceOrder,
        state.response?.total,
        _hint(state),
        vm,
        state,
      ),
    );
  }

  bool _isOrdering(OrderPreviewState state) =>
      state.submitStatus == OrderSubmitStatus.submitting ||
      state.submitStatus == OrderSubmitStatus.success;

  Widget _buildDeliverySection(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
    bool isLoading,
  ) {
    return AppCard(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      title: Text(context.l10n.preview_delivery_section),
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            _buildBranchesSelect(state, vm),
            _buildForm(state, vm),
            if (isLoading)
              const _SkeletonBar(height: 64)
            else
              _DeliveryFee(
                fee: state.response?.deliveryFee,
                voucher: state.response?.deliveryVoucher,
                km: state.response?.km,
                unavailable: _serverError(state, const {
                  PreviewErrorCode.DELIVERY_FEE_UNAVAILABLE,
                }),
              ),
          ],
        ),
      ),
    );
  }

  /// The label of the first server error with one of [codes], if any.
  String? _serverError(OrderPreviewState state, Set<PreviewErrorCode> codes) {
    for (final error in state.response?.errors ?? <PreviewErrorDto?>[]) {
      if (error != null && codes.contains(error.code)) {
        return previewErrorLabel(context.l10n, error.code);
      }
    }
    return null;
  }

  Widget _buildBranchesSelect(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
  ) {
    if (state.branchListStatus == BranchListLoadStatus.failure) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(context.l10n.preview_branches_failed),
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: vm.loadBranches,
            child: Text(context.l10n.retry),
          ),
        ],
      );
    }

    final theme = ShadTheme.of(context);
    final branchId = state.request?.branchId;
    final selected = state.branchInfos
        .where((b) => b.id == branchId)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        AppSingleSelect(
          label: context.l10n.branch,
          placeholder: context.l10n.preview_select_branch,
          errorText: state.request != null && branchId == null
              ? context.l10n.preview_branch_required
              : _serverError(state, const {
                  PreviewErrorCode.BRANCH_CLOSED,
                  PreviewErrorCode.BRANCH_NOT_FOUND,
                }),
          options: [
            for (final branch in state.branchInfos)
              AppSelectOption(
                value: branch.id,
                label: branch.name,
                description: branch.address,
              ),
          ],
          onChanged: vm.updateBranch,
        ),
        if (selected != null)
          Text(selected.address, style: theme.textTheme.muted),
      ],
    );
  }

  Widget _buildVoucherSection(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
    bool isLoading,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isLoading) ...const [
          _SkeletonBar(height: 56),
          SizedBox(height: 8),
          _SkeletonBar(height: 56),
        ] else ...[
          _VoucherSlot(
            voucher: state.response?.orderVoucher,
            icon: Icons.shopping_bag_outlined,
            emptyText: context.l10n.preview_no_order_voucher,
            onRemove: () =>
                _removeVoucher(state.response!.orderVoucher!, isOrder: true),
          ),
          _VoucherSlot(
            voucher: state.response?.deliveryVoucher,
            icon: Icons.local_shipping_outlined,
            emptyText: context.l10n.preview_no_delivery_voucher,
            onRemove: () => _removeVoucher(
              state.response!.deliveryVoucher!,
              isOrder: false,
            ),
          ),
        ],
        const SizedBox(height: 12),
        AppButton(
          variant: AppButtonVariant.secondary,
          onPressed: _openVoucherPicker,
          enable: !isLoading,
          child: Text(context.l10n.chooseVouchers),
        ),
      ],
    );
  }

  void _removeVoucher(PreviewVoucherDto voucher, {required bool isOrder}) {
    // untick it in the picker too, or confirming there would add it back
    final picker = ref.read(chooseVoucherViewModelProvider);
    final picked = isOrder ? picker.orderVoucher : picker.deliveryVoucher;
    if (picked != null && picked.userVoucherId == voucher.userVoucherId) {
      ref.read(chooseVoucherViewModelProvider.notifier).toggleVoucher(picked);
    }

    ref
        .read(orderPreviewViewModelProvider.notifier)
        .removeVoucher(isOrderVoucher: isOrder);
  }

  /// What the customer pays less than the undiscounted items plus delivery.
  /// Worked out from the total, so a voucher is never counted twice.
  Decimal? _saved(OrderPreviewState state) {
    final response = state.response;
    final total = response?.total;
    if (state.loadStatus != OrderPreviewLoadStatus.success ||
        response == null ||
        total == null ||
        response.items.any((i) => !i.valid)) {
      return null;
    }

    final fullPrice = response.items.fold(
      response.deliveryFee ?? Decimal.zero,
      (sum, item) => sum + item.lineTotal,
    );
    final saved = fullPrice - total;
    return saved > Decimal.zero ? saved : null;
  }

  Widget _placeOrderBar(
    bool isReady,
    Decimal? total,
    String? hintText,
    OrderPreviewViewModel vm,
    OrderPreviewState state,
  ) {
    final theme = Theme.of(context);
    final saved = _saved(state);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // left: takes all the remaining width, so long text wraps instead of overflowing
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isReady
                        ? context.l10n.preview_total
                        : context.l10n.preview_estimate,
                    style: theme.textTheme.bodySmall,
                  ),
                  if (state.loadStatus == OrderPreviewLoadStatus.initial ||
                      state.loadStatus == OrderPreviewLoadStatus.loading)
                    const _SkeletonBar(width: 100, height: 20)
                  else
                    Text(
                      CurrencyFormatter.format(total),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (saved != null)
                    Text(
                      context.l10n.preview_you_save(
                        CurrencyFormatter.format(saved),
                      ),
                      style: ShadTheme.of(context).textTheme.small.copyWith(
                        color: ShadTheme.of(context).colorScheme.positive,
                      ),
                    ),

                  if (!isReady && hintText != null)
                    Text(
                      hintText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // right: the button
            AppButton(
              onPressed: () {
                final request = state.request;

                // a second tap can land before the button redraws as disabled
                if (_isOrdering(ref.read(orderPreviewViewModelProvider))) {
                  return;
                }

                // never order with a number other than the one on screen
                if (request == null || !_applyPhone()) return;

                // a focused field must not send a new preview mid-order
                FocusManager.instance.primaryFocus?.unfocus();

                vm.sendCreateOrder(
                  OrderCreateRequest(
                    previewRequest: request,
                    paymentMethod: _paymentMethod,
                  ),
                );
              },
              variant: AppButtonVariant.primary,
              enable: isReady,
              child: Text(context.l10n.placeOrder),
            ),
          ],
        ),
      ),
    );
  }

  String? _hint(OrderPreviewState state) {
    final response = state.response;
    if (response == null ||
        state.loadStatus != OrderPreviewLoadStatus.success) {
      return null;
    }
    if (response.readyToPlaceOrder) {
      return null;
    }
    if (response.items.any((i) => !i.valid)) {
      return context.l10n.preview_fix_items;
    }
    final labels = {
      for (final error in response.errors ?? <PreviewErrorDto?>[])
        if (error != null) previewErrorLabel(context.l10n, error.code),
    };
    return labels.isEmpty ? null : labels.join('\n');
  }

  Widget _buildForm(OrderPreviewState state, OrderPreviewViewModel vm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        AddressAutoCompleteSearch(
          onAddressSelected: vm.updateAddress,
          initialText: widget.initialRequest.address,
          onPendingChanged: (pending) =>
              setState(() => _addressPending = pending),
          errorText: state.request != null && state.request!.address == null
              ? context.l10n.preview_error_address_required
              : _serverError(state, const {
                  PreviewErrorCode.OUT_OF_DELIVERY_RANGE,
                }),
        ),
        AppInputField(
          controller: phoneController,
          focusNode: _phoneFocus,
          keyboardInputType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9+\s.\-()]')),
          ],
          errorText: switch (_phoneError) {
            _PhoneError.required => context.l10n.preview_phone_required,
            _PhoneError.invalid => context.l10n.invalid_phone,
            null => null,
          },
          // clear the error while typing, it is checked again on leaving
          onChanged: (_) {
            if (_phoneError != null) setState(() => _phoneError = null);
          },
          trailingIcon: IconButton(
            onPressed: _applyPhone,
            icon: const Icon(Icons.check),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return AppSingleSelect(
      label: context.l10n.paymentMethod2,
      initialValue: _paymentMethod,
      onChanged: (paymentMethod) {
        setState(() {
          _paymentMethod = paymentMethod ?? PaymentMethod.COD;
        });
      },
      options: [
        AppSelectOption(value: PaymentMethod.COD, label: "COD"),
        AppSelectOption(value: PaymentMethod.VN_PAY, label: "VN PAY"),
      ],
    );
  }

  Widget _buildBody(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
    bool isLoading,
  ) {
    final response = state.response;

    if (isLoading) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [_SkeletonBar(height: 96), _SkeletonBar(height: 96)],
      );
    }
    if (response == null) {
      return Text(context.l10n.errorLoadingPreviewOrder);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        // broken lines first, so they are not missed
        for (final line in response.items)
          if (!line.valid)
            _InvalidLine(
              line: line,
              errors: [
                ...?line.errors?.whereType<PreviewErrorDto>(),
                ...?response.errors?.whereType<PreviewErrorDto>().where(
                  (e) => e.lineId == line.lineId,
                ),
              ],
              onRemove: () => vm.removeLine(line.lineId),
            ),
        for (final line in response.items)
          if (line.valid)
            ShadItem.outline(
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: _LineDetails(line: line),
              actions: _LinePrice(line: line),
            ),
      ],
    );
  }

  Future<void> _openVoucherPicker() async {
    final result = await context
        .push<({VoucherResponse? order, VoucherResponse? delivery})>(
          "/voucher-picker",
        );

    if (!mounted || result == null) return; // backed out: change nothing

    ref
        .read(orderPreviewViewModelProvider.notifier)
        .updateVouchers(result.order, result.delivery);
  }
}

enum _PhoneError { required, invalid }

/// Placeholder block, same look as the one on the order detail page.
class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({this.width = double.infinity, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.muted,
        borderRadius: theme.radius,
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}

class _DeliveryFee extends StatelessWidget {
  const _DeliveryFee({
    required this.fee,
    required this.voucher,
    required this.km,
    required this.unavailable,
  });

  /// The fee before any voucher.
  final Decimal? fee;
  final PreviewVoucherDto? voucher;
  final Decimal? km;
  final String? unavailable;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final fee = this.fee;
    final voucher = this.voucher;
    final discount = voucher?.status == VoucherApplyStatus.APPLICABLE
        ? voucher!.totalDiscountAmount
        : Decimal.zero;
    final discounted = fee != null && discount > Decimal.zero;
    // never below free, whatever the voucher is worth
    final toPay = !discounted
        ? fee
        : (discount < fee ? fee - discount : Decimal.zero);

    return ShadItem.muted(
      media: const Icon(LucideIcons.truck),
      title: Text(context.l10n.preview_delivery_fee),
      description: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (km != null)
            Text(
              context.l10n.preview_distance(
                NumberFormat(
                  '#,##0.#',
                  Localizations.localeOf(context).toString(),
                ).format(km!.toDouble()),
              ),
              style: theme.textTheme.small,
            ),
          if (fee == null)
            Text(unavailable ?? context.l10n.preview_delivery_fee_pending),
        ],
      ),
      actions: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (discounted)
            Text(
              CurrencyFormatter.format(fee),
              style: theme.textTheme.muted.copyWith(
                decoration: TextDecoration.lineThrough,
              ),
            ),
          Text(CurrencyFormatter.format(toPay), style: theme.textTheme.large),
        ],
      ),
    );
  }
}

class _LineDetails extends StatelessWidget {
  const _LineDetails({required this.line});

  final CartItemResponseDto line;

  static String _cap(String s, {int max = 16}) =>
      s.length <= max ? s : '${s.substring(0, max - 1)}…';

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final options = line.optionItemNames;
    final note = line.note?.trim();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrap instead of Row, so many options go to the next line
        if (options.isNotEmpty)
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (final opt in options)
                if (opt != null && opt.isNotEmpty)
                  ShadBadge(
                    child: Text(
                      _cap(opt),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis, // safety net
                    ),
                  ),
            ],
          ),
        // size sits under the options
        const SizedBox(height: 4),
        Text(line.sizeName, style: theme.textTheme.small),
        // custom note from the customer
        if (note != null && note.isNotEmpty) ...[
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                LucideIcons.stickyNote,
                size: 14,
                color: theme.colorScheme.mutedForeground,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  note,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.muted.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// A line the server refused: says why and offers to remove it.
class _InvalidLine extends StatelessWidget {
  const _InvalidLine({
    required this.line,
    required this.errors,
    required this.onRemove,
  });

  final CartItemResponseDto line;
  final List<PreviewErrorDto> errors;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final destructive = theme.colorScheme.destructive;
    final reasons = {
      for (final error in errors) previewErrorLabel(context.l10n, error.code),
    };
    if (reasons.isEmpty) reasons.add(context.l10n.preview_item_unavailable);

    return ShadItem.outline(
      decoration: ShadDecoration(
        border: ShadBorder.all(color: destructive, width: 2),
      ),
      media: ShadItemMedia.image(src: line.thumbnailUrl),
      title: Text('${line.productName} x${line.quantity}'),
      description: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          ShadBadge.destructive(
            child: Text(context.l10n.preview_item_unavailable),
          ),
          for (final reason in reasons)
            if (reason != context.l10n.preview_item_unavailable)
              Text(
                reason,
                style: theme.textTheme.small.copyWith(color: destructive),
              ),
          _LineDetails(line: line),
          AppButton(
            variant: AppButtonVariant.destructive,
            onPressed: onRemove,
            child: Text(context.l10n.preview_remove),
          ),
        ],
      ),
    );
  }
}

class _VoucherSlot extends StatelessWidget {
  const _VoucherSlot({
    required this.voucher,
    required this.icon,
    required this.emptyText,
    required this.onRemove,
  });

  final PreviewVoucherDto? voucher;
  final IconData icon;
  final String emptyText;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final voucher = this.voucher;
    if (voucher == null) {
      return ShadItem.muted(media: Icon(icon), title: Text(emptyText));
    }

    final theme = ShadTheme.of(context);
    final rejected = voucher.status == VoucherApplyStatus.REJECTED;
    final destructive = theme.colorScheme.destructive;

    return ShadItem.outline(
      media: Icon(icon),
      title: Text(voucher.name),
      description: rejected
          ? Text(
              voucherRejectLabel(context.l10n, voucher.rejectReason),
              style: theme.textTheme.small.copyWith(color: destructive),
            )
          : null,
      decoration: rejected
          ? ShadDecoration(border: ShadBorder.all(color: destructive, width: 2))
          : null,
      actions: ShadIconButton.ghost(
        icon: Icon(LucideIcons.x, semanticLabel: context.l10n.preview_remove),
        onPressed: onRemove,
      ),
    );
  }
}

class _LinePrice extends StatelessWidget {
  const _LinePrice({required this.line});

  final CartItemResponseDto line;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final saved = line.lineTotal - line.finalPrice;
    final hasDiscount = saved > Decimal.zero;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 2,
      children: [
        // original price, struck through, only when something was reduced
        if (hasDiscount)
          Text(
            CurrencyFormatter.format(line.lineTotal),
            style: theme.textTheme.muted.copyWith(
              decoration: TextDecoration.lineThrough,
              fontSize: 12,
            ),
          ),
        Text(
          CurrencyFormatter.format(line.finalPrice),
          style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w700),
        ),
        if (hasDiscount) ...[
          Text(
            '-${CurrencyFormatter.format(saved)}',
            style: theme.textTheme.small.copyWith(
              color: theme.colorScheme.positive,
            ),
          ),
          Text('x${line.quantity}', style: theme.textTheme.muted),
        ],
      ],
    );
  }
}
