import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/cart_item_response_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_voucher_dto.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_preview_view_model.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/vn_pay_web_view_page.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/choose_voucher_list_state.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/model/address.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class OrderPreviewPage extends ConsumerStatefulWidget {
  const OrderPreviewPage({super.key, required this.initialRequest});

  final OrderPreviewRequest initialRequest;

  @override
  ConsumerState<OrderPreviewPage> createState() => _OrderPreviewPageState();
}

class _OrderPreviewPageState extends ConsumerState<OrderPreviewPage> {
  // String _vnd(Decimal? v) => v == null
  //     ? '—'
  //     : '${NumberFormat.decimalPattern('vi').format(v.toDouble())}đ';

  final phoneController = TextEditingController();
  PaymentMethod _paymentMethod = PaymentMethod.COD;

  final _testPlain = TextEditingController();
  final _testShad = TextEditingController();
  final _testApp = TextEditingController();

  @override
  void initState() {
    super.initState();
    phoneController.text = widget.initialRequest.phone ?? "";

    Future.microtask(() {
      final vm = ref.watch(orderPreviewViewModelProvider.notifier);

      vm.previewOrder(widget.initialRequest);
      vm.loadBranches();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(orderPreviewViewModelProvider, (previous, next) {
      if (next.submitStatus == OrderSubmitStatus.success) {
        final response = next.submitResponse;

        if (response == null) return;

        ref.read(cartViewModelProvider.notifier).clear();

        if (response.vnpayUrl != null) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => VnPayWebViewPage(paymentUrl: response.vnpayUrl!),
            ),
          );
          return;
        }

        // COD flow
        AppToast.success(
          context,
          title: context.l10n.createOrderSuccessOrder(response.orderId),
        );

        context.go("/customer-home");
      }
    });

    final state = ref.watch(orderPreviewViewModelProvider);
    final vm = ref.read(orderPreviewViewModelProvider.notifier);
    final response = state.response;
    final isLoading = state.loadStatus == OrderPreviewLoadStatus.loading;
    final canPlaceOrder =
        state.loadStatus == OrderPreviewLoadStatus.success &&
        (response?.readyToPlaceOrder ?? false);

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.preview, leading: AppBackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AppLoadingOverlay(
          isLoading: isLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              _buildBranchesSelect(state, vm),
              const SizedBox(height: 10),
              _buildForm(vm),
              const SizedBox(height: 10),
              _buildBody(state, vm, isLoading),
              const SizedBox(height: 10),
              _buildVoucherSection(state, vm),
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

  Widget _buildBranchesSelect(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
  ) {
    return AppSingleSelect(
      label: context.l10n.branch,
      options: [
        for (final branch in state.branchInfos)
          AppSelectOption(value: branch.id, label: branch.name),
      ],
      onChanged: vm.updateBranch,
    );
  }

  Widget _buildVoucherSection(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildVoucherSlot(
          state.response?.orderVoucher,
          Icons.shopping_bag_outlined,
          "No order voucher", //TODO: l10n
        ),
        _buildVoucherSlot(
          state.response?.deliveryVoucher,
          Icons.local_shipping_outlined,
          "No delivery voucher", //TODO: l10n
        ),
        const SizedBox(height: 12),
        AppButton(
          variant: AppButtonVariant.secondary,
          onPressed: _openVoucherPicker,
          child: Text(context.l10n.chooseVouchers),
        ),
      ],
    );
  }

  Widget _buildVoucherSlot(
    PreviewVoucherDto? voucher,
    IconData icon,
    String emptyText,
  ) {
    if (voucher == null) {
      return ShadItem.muted(media: Icon(icon), title: Text(emptyText));
    }
    final applicable = voucher.status == VoucherApplyStatus.APPLICABLE;
    return ShadItem.outline(
      media: Icon(icon),
      title: Text(voucher.name),
      decoration: applicable
          ? null
          : ShadDecoration(border: ShadBorder.all(color: Colors.red)),
    );
  }

  Widget _placeOrderBar(
    bool isReady,
    Decimal? total,
    String? hintText,
    OrderPreviewViewModel vm,
    OrderPreviewState state,
  ) {
    final theme = Theme.of(context);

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
                    isReady ? 'Total' : 'Estimate',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(
                    CurrencyFormatter.format(total),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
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

                if (request == null) return;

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
      return "Remove or fix the highlighted line";
    }
    if (response.errors?.isNotEmpty ?? false) {
      return response.errors!.map((error) => error?.message).join('\n');
    }
    return null;
    //TODO: other hint
  }

  Widget _buildForm(OrderPreviewViewModel vm) {
    return Column(
      children: [
        AddressAutoCompleteSearch(
          onAddressSelected: vm.updateAddress,
          initialText: widget.initialRequest.address,
        ),
        const SizedBox(height: 20),

        AppInputField(
          controller: phoneController,
          keyboardInputType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9+\s.\-()]')),
          ], // only if AppInputField exposes this parameter
          trailingIcon: IconButton(
            onPressed: () {
              final phone = normalizeVnPhone(phoneController.text);
              if (phone == null) {
                AppToast.error(
                  context,
                  title: context.l10n.invalid_phone,
                ); // match your AppToast API
                return;
              }
              phoneController.text = phone; // show the normalized value
              vm.updatePhone(phone);
            },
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

  String _cap(String s, {int max = 16}) =>
      s.length <= max ? s : '${s.substring(0, max - 1)}…';

  Widget _buildLineDetails({
    required List<String?> options,
    required String sizeName,
    required String? note,
  }) {
    final theme = ShadTheme.of(context);
    final trimmedNote = note?.trim();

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
        Text(sizeName, style: theme.textTheme.small),
        // custom note from the customer
        if (trimmedNote != null && trimmedNote.isNotEmpty) ...[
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
                  trimmedNote,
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

  Widget _buildBody(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
    bool isLoading,
  ) {
    final response = state.response;

    if (response == null) {
      if (state.loadStatus == OrderPreviewLoadStatus.failure) {
        return Text(context.l10n.errorLoadingPreviewOrder);
      }
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        for (final line in response.items)
          if (line.valid)
            ShadItem.outline(
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: _buildLineDetails(
                options: line.optionItemNames,
                sizeName: line.sizeName,
                note: line.note,
              ),
              actions: _LinePrice(line: line),
            )
          else
            ShadItem.muted(
              backgroundColor: Colors.red,
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: _buildLineDetails(
                options: line.optionItemNames,
                sizeName: line.sizeName,
                note: line.note,
              ),
              actions: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('x${line.quantity}'),
                  ShadIconButton.ghost(
                    icon: const Icon(LucideIcons.trash2),
                    onPressed: () => vm.removeLine(line.lineId),
                  ),
                ],
              ),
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

  /// Returns the normalized number, or null if it isn't a valid VN mobile number.
  String? normalizeVnPhone(String input) {
    final cleaned = input.replaceAll(RegExp(r'[\s.\-()]'), '');
    // +84 / 84 prefix -> 0
    final local = cleaned.replaceFirst(RegExp(r'^(\+84|84)'), '0');
    return RegExp(r'^0[35789]\d{8}$').hasMatch(local) ? local : null;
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
        if (hasDiscount)
          // ShadBadge(child: Text('-${CurrencyFormatter.format(saved)}')),
          Text('x${line.quantity}', style: theme.textTheme.muted),
      ],
    );
  }
}
