import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/address_auto_complete_search.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_voucher_dto.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_preview_view_model.dart';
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

  @override
  void initState() {
    super.initState();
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
        AppToast.success(
          context,
          title:
              "Create Order success, order id: ${next.submitResponse?.orderId}",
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
      appBar: AppAppBar(title: "Preview", leading: AppBackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AppLoadingOverlay(
          isLoading: isLoading,
          child: Column(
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
      label: "Branch",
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
          "No order voucher",
        ),
        _buildVoucherSlot(
          state.response?.deliveryVoucher,
          Icons.local_shipping_outlined,
          "No delivery voucher",
        ),
        const SizedBox(height: 12),
        AppButton(
          variant: AppButtonVariant.secondary,
          onPressed: _openVoucherPicker,
          child: const Text("Choose vouchers"),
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
              child: const Text('Place order'),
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
        AddressAutoCompleteSearch(onAddressSelected: vm.updateAddress),
        const SizedBox(height: 20),
        AppInputField(
          controller: phoneController,
          keyboardInputType: TextInputType.phone,
          trailingIcon: IconButton(
            onPressed: () {
              vm.updatePhone(phoneController.text);
            },
            icon: Icon(Icons.check),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return AppSingleSelect(
      label: "Payment method:",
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

    if (response == null) {
      if (state.loadStatus == OrderPreviewLoadStatus.failure) {
        return const Text("Error loading preview order");
      }

      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      // padding: const EdgeInsets.all(16),
      children: [
        for (final line in response.items)
          if (line.valid)
            ShadItem.outline(
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: Row(
                children: [
                  for (final opt in line.optionItemNames)
                    ShadBadge(child: Text(opt ?? "")),
                  Text(line.sizeName),
                ],
              ),
              actions: Text(CurrencyFormatter.format(response.total)),
            )
          else
            ShadItem.muted(
              backgroundColor: Colors.red,
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: Row(
                children: [
                  for (final opt in line.optionItemNames)
                    ShadBadge(child: Text(opt ?? "")),
                  Text(line.sizeName),
                ],
              ),
              actions: IconButton(
                onPressed: () => vm.removeLine(line.lineId),
                icon: Icon(Icons.delete),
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
}
