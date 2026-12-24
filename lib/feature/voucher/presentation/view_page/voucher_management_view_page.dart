import 'package:restaurant_app_fe/share/api_error_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/voucher_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/voucher_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

// Dates are shown as day/month/year.
final _dateFormat = DateFormat('dd/MM/yyyy');

/// Admin screen that lists all vouchers, one page at a time.
class VoucherManagementViewPage extends ConsumerStatefulWidget {
  const VoucherManagementViewPage({super.key});

  @override
  ConsumerState<VoucherManagementViewPage> createState() =>
      _VoucherManagementViewPageState();
}

class _VoucherManagementViewPageState
    extends ConsumerState<VoucherManagementViewPage> {
  // kept here because state.currentPage only moves once a request succeeds
  int _requestedPage = 1;

  // Vouchers whose switch is waiting for the server, so it can't be tapped twice.
  final Set<String> _savingIds = {};

  // Load the first page when the screen opens.
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(1));
  }

  // Asks the view model for one page, and remembers which page was asked for.
  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(voucherListViewModelProvider.notifier)
        .getVouchers(page: page);
  }

  // Opens the create screen; it returns true when a voucher was created.
  Future<void> _openCreateVoucher() async {
    final created = await context.push<bool>('/voucher-create');

    // the list is newest first, so a new voucher is on page 1
    if (created == true) await _load(1);
  }

  // Runs when a switch is tapped: save the new status, then say how it went.
  Future<void> _setActive(VoucherResponse voucher, bool active) async {
    final id = voucher.voucherId;
    if (_savingIds.contains(id)) return;

    setState(() => _savingIds.add(id));
    final result = await ref
        .read(voucherListViewModelProvider.notifier)
        .updateStatus(id, active ? 'ACTIVE' : 'INACTIVE');
    if (!mounted) return;
    setState(() => _savingIds.remove(id));

    final l10n = context.l10n;
    if (result.ok) {
      AppToast.success(
        context,
        title: active ? l10n.voucher_switched_on : l10n.voucher_switched_off,
      );
    } else {
      AppToast.error(
        context,
        title: l10n.voucher_switch_failed,
        description: apiErrorText(l10n, result.error),
      );
    }
  }

  // Screen layout: title bar with the + button, the list, and the page buttons at the bottom.
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(voucherListViewModelProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_vouchers,
        leading: const AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Tooltip(
              message: l10n.createVoucher,
              child: ShadIconButton(
                icon: const Icon(LucideIcons.plus),
                onPressed: _openCreateVoucher,
              ),
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.listStatus == VoucherListLoadStatus.loading,
        child: SizedBox.expand(child: _buildBody(state)),
      ),
      bottomNavigationBar: SafeArea(
        child: AppPaginate(
          currentPage: state.currentPage,
          totalPage: state.totalPage,
          enabled: state.listStatus == VoucherListLoadStatus.success,
          onPageChanged: _load,
        ),
      ),
    );
  }

  // Shows the list, a retry button or nothing, depending on the loading status.
  Widget _buildBody(VoucherListState state) {
    switch (state.listStatus) {
      case VoucherListLoadStatus.loading:
      case VoucherListLoadStatus.success:
        return _VoucherList(
          vouchers: state.vouchers,
          isLoading: state.listStatus == VoucherListLoadStatus.loading,
          onRefresh: () => _load(_requestedPage),
          savingIds: _savingIds,
          onActiveChanged: _setActive,
        );

      case VoucherListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case VoucherListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }
}

/// The scrolling list of vouchers, with pull-to-refresh.
class _VoucherList extends StatelessWidget {
  const _VoucherList({
    required this.vouchers,
    required this.isLoading,
    required this.onRefresh,
    required this.savingIds,
    required this.onActiveChanged,
  });

  final List<VoucherResponse> vouchers;
  final bool isLoading;
  final RefreshCallback onRefresh;
  // Passed down to each row's switch.
  final Set<String> savingIds;
  final void Function(VoucherResponse voucher, bool active) onActiveChanged;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        // an empty list stays scrollable, so pull-to-refresh works
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: vouchers.isEmpty ? 1 : vouchers.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (vouchers.isNotEmpty) {
            final voucher = vouchers[index];
            return _VoucherRow(
              key: ValueKey(voucher.voucherId),
              voucher: voucher,
              isSaving: savingIds.contains(voucher.voucherId),
              onActiveChanged: (active) => onActiveChanged(voucher, active),
            );
          }
          // nothing to report until the response is in
          if (isLoading) return const SizedBox.shrink();
          return Center(child: Text(context.l10n.noDataAvailable));
        },
      ),
    );
  }
}

/// One voucher: icon, name, code, type and target, dates, status and on/off switch.
class _VoucherRow extends StatelessWidget {
  const _VoucherRow({
    super.key,
    required this.voucher,
    required this.isSaving,
    required this.onActiveChanged,
  });

  final VoucherResponse voucher;
  final bool isSaving;
  final ValueChanged<bool> onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    // Turn the server's type and target values into translated text and an icon.
    final type = switch (voucher.voucherType) {
      VoucherType.FIXED_OFF_ORDER => l10n.voucher_type_fixed_off_order,
      VoucherType.PERCENTAGE_OFF_ORDER =>
        l10n.voucher_type_percentage_off_order,
      VoucherType.DELIVERY_FLAT_DISCOUNT_UNDER_KM =>
        l10n.voucher_type_delivery_flat_under_km,
    };
    final (icon, target) = switch (voucher.voucherTarget) {
      VoucherTarget.ORDER => (
        Icons.shopping_bag_outlined,
        l10n.voucher_target_order,
      ),
      VoucherTarget.DELIVERY => (
        Icons.local_shipping_outlined,
        l10n.voucher_target_delivery,
      ),
    };
    // The server sends UTC times; show them in the phone's time zone.
    final start = _dateFormat.format(voucher.startAt.toLocal());
    final end = _dateFormat.format(voucher.endAt.toLocal());

    return ShadItem.outline(
      media: Icon(icon),
      title: Text(
        voucher.voucherName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
      ),
      description: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(voucher.voucherCode),
          Text('$type · $target'),
          Text('$start – $end'),
          _StatusBadge(voucher: voucher),
        ],
      ),
      // On means the server status is ACTIVE; greyed out while saving.
      actions: Tooltip(
        message: l10n.voucher_switch_tooltip,
        child: ShadSwitch(
          value: voucher.voucherStatus == 'ACTIVE',
          enabled: !isSaving,
          onChanged: onActiveChanged,
        ),
      ),
    );
  }
}

/// Coloured label: Inactive, Expired, Scheduled or Active.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.voucher});

  final VoucherResponse voucher;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = ShadTheme.of(context).colorScheme;
    final now = DateTime.now();

    // the server keeps a voucher ACTIVE after it ends, so dates count too
    if (voucher.voucherStatus == 'INACTIVE') {
      return ShadBadge.secondary(child: Text(l10n.inactive2));
    }
    if (voucher.endAt.isBefore(now)) {
      return ShadBadge.destructive(child: Text(l10n.voucher_status_expired));
    }
    if (voucher.startAt.isAfter(now)) {
      return ShadBadge.outline(child: Text(l10n.voucher_status_scheduled));
    }
    if (voucher.voucherStatus == 'ACTIVE') {
      return ShadBadge(
        backgroundColor: colors.positive,
        hoverBackgroundColor: colors.positive,
        foregroundColor: colors.positiveForeground,
        child: Text(l10n.active2),
      );
    }
    return ShadBadge.secondary(child: Text(voucher.voucherStatus));
  }
}
