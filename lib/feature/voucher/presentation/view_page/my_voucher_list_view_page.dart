import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/my_voucher_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/my_voucher_list_view_model.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/claim_voucher_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class MyVoucherListViewPage extends ConsumerStatefulWidget {
  const MyVoucherListViewPage({super.key});

  @override
  ConsumerState<MyVoucherListViewPage> createState() =>
      _MyVoucherListViewPageState();
}

class _MyVoucherListViewPageState extends ConsumerState<MyVoucherListViewPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(myVoucherListViewModelProvider.notifier).getMyVouchers(null, 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final listState = ref.watch(myVoucherListViewModelProvider);
    final vm = ref.read(myVoucherListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.myVouchers),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildClaimSection(vm),
              const SizedBox(height: 20),
              AppLoadingOverlay(
                isLoading:
                    listState.listStatus == MyVoucherListLoadStatus.loading,
                child: _buildList(listState),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList(MyVoucherListState state) {
    return Column(
      children: [
        for (final voucher in state.myVouchers)
          ShadItem.outline(
            media: voucher.voucherTarget == VoucherTarget.ORDER
                ? const Icon(Icons.shopping_bag_outlined)
                : const Icon(Icons.local_shipping_outlined),
            title: Text(voucher.voucherName),
            description: Text(voucher.voucherCode),
            actions: AppButton(
              variant: AppButtonVariant.secondary,
              onPressed: () => showVoucherDetailDialog(
                context,
                name: voucher.voucherName,
                code: voucher.voucherCode,
                description: voucher.description, // TODO: your real field name
              ),
              child: Text(context.l10n.detail),
            ),
          ),
      ],
    );
  }

  Future<void> showVoucherDetailDialog(
    BuildContext context, {
    required String name,
    required String code,
    String? description,
  }) {
    final l10n = context.l10n;
    final text = description?.trim();

    return showShadDialog<void>(
      context: context,
      builder: (dialogContext) => ShadDialog(
        title: Text(name),
        description: Text(code),
        actions: [
          ShadButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.close),
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          // long descriptions scroll instead of overflowing the dialog
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 280),
            child: SingleChildScrollView(
              child: Text(
                (text == null || text.isEmpty)
                    ? l10n.no_voucher_description
                    : text,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildClaimSection(MyVoucherListViewModel vm) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () {
              _openClaimForm(vm);
            },
            child: Text(context.l10n.claimVoucher),
          ),
        ),
      ],
    );
  }

  Future<void> _openClaimForm(MyVoucherListViewModel vm) async {
    final result = await AppDialog.show<bool>(
      context: context,
      builder: (_) => ClaimVoucherDialog(),
    );

    if (!mounted) return;

    if (result == true) {
      vm.getMyVouchers(null, 0);
    }
  }
}
