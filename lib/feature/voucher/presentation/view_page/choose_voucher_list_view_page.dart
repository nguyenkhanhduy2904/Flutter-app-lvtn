import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/pickable_voucher.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/choose_voucher_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/choose_voucher_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ChooseVoucherListViewPage extends ConsumerStatefulWidget {
  const ChooseVoucherListViewPage({super.key});

  @override
  ConsumerState<ChooseVoucherListViewPage> createState() =>
      _ChooseVoucherListViewPageState();
}

class _ChooseVoucherListViewPageState
    extends ConsumerState<ChooseVoucherListViewPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(chooseVoucherViewModelProvider.notifier).getPickableVouchers(0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chooseVoucherViewModelProvider);
    final vm = ref.read(chooseVoucherViewModelProvider.notifier);
    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.chooseVoucher,
        leading: AppBackButton(),
      ),
      body: AppLoadingOverlay(
        isLoading: state.listStatus == ChooseVoucherListLoadStatus.loading,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(children: [_buildList(state, vm)]),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            variant: AppButtonVariant.primary,
            onPressed: _confirm,
            child: Text(context.l10n.confirm),
          ),
        ),
      ),
    );
  }

  Widget _buildList(ChooseVoucherListState state, ChooseVoucherViewModel vm) {
    return Column(
      children: [
        for (final voucher in state.pickableVoucher)
          _buildItem(voucher, state, vm),
      ],
    );
  }

  Widget _buildItem(
    PickableVoucher item,
    ChooseVoucherListState state,
    ChooseVoucherViewModel vm,
  ) {
    final v = item.voucher;
    final isOrder = v.voucherTarget == VoucherTarget.ORDER;

    final slot = isOrder ? state.orderVoucher : state.deliveryVoucher;
    final isSelected = slot?.voucherId == v.voucherId;
    final blockedByOther = slot != null && !isSelected;
    final enabled = item.isPickable && !blockedByOther;

    final l10n = context.l10n;
    final note = !item.isPickable
        ? switch (item.reason) {
            PickableVoucherReason.expired => l10n.preview_voucher_expired,
            PickableVoucherReason.notStarted =>
              l10n.preview_voucher_not_started,
            null => null,
          }
        : blockedByOther
        ? isOrder
              ? l10n.voucher_other_order_selected
              : l10n.voucher_other_delivery_selected
        : null;

    final media = isOrder
        ? const Icon(Icons.shopping_bag_outlined)
        : const Icon(Icons.local_shipping_outlined);
    final title = Text(v.voucherName);
    final description = Text(note ?? v.voucherCode);
    final actions = ShadCheckbox(
      value: isSelected,
      enabled: enabled,
      onChanged: (_) => vm.toggleVoucher(v),
    );

    return enabled
        ? ShadItem.outline(
            media: media,
            title: title,
            description: description,
            actions: actions,
          )
        : ShadItem.muted(
            media: media,
            title: title,
            description: description,
            actions: actions,
          );
  }

  void _confirm() {
    final s = ref.read(chooseVoucherViewModelProvider);
    context.pop((order: s.orderVoucher, delivery: s.deliveryVoucher));
  }
}
