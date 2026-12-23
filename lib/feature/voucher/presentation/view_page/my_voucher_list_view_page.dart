import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/enum/voucher_enum.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/my_voucher_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/my_voucher_list_view_model.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/claim_voucher_dialog.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/user_voucher_status_label.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

final _dateFormat = DateFormat('dd/MM/yyyy');

class MyVoucherListViewPage extends ConsumerStatefulWidget {
  const MyVoucherListViewPage({super.key});

  @override
  ConsumerState<MyVoucherListViewPage> createState() =>
      _MyVoucherListViewPageState();
}

class _MyVoucherListViewPageState extends ConsumerState<MyVoucherListViewPage> {
  UserVoucherStatus _tab = UserVoucherStatus.UNUSED;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load({int page = 1}) {
    return ref
        .read(myVoucherListViewModelProvider.notifier)
        .getMyVouchers(_tab.name, page: page);
  }

  /// Reloads the page the user is on.
  Future<void> _refresh() {
    final state = ref.read(myVoucherListViewModelProvider);
    final samePage = state.status == _tab.name && state.currentPage > 1;
    return _load(page: samePage ? state.currentPage : 1);
  }

  void _selectTab(UserVoucherStatus tab) {
    if (tab == _tab) return;
    setState(() => _tab = tab);
    _load();
  }

  void _onStateChanged(MyVoucherListState? previous, MyVoucherListState next) {
    // A slow request for the other tab can land after this tab's own.
    if (next.listStatus == MyVoucherListLoadStatus.success &&
        next.status != _tab.name) {
      _load();
      return;
    }

    // A failed reload keeps the old list on screen, so say it failed.
    if (next.listStatus == MyVoucherListLoadStatus.failure &&
        previous?.listStatus != MyVoucherListLoadStatus.failure &&
        next.status == _tab.name &&
        next.myVouchers.isNotEmpty) {
      AppToast.error(context, title: context.l10n.voucher_load_failed);
    }
  }

  Future<void> _openClaimForm() async {
    final result = await AppDialog.show<bool>(
      context: context,
      builder: (_) => const ClaimVoucherDialog(),
    );

    if (!mounted || result != true) return;

    // a claimed voucher is unused, so show it
    setState(() => _tab = UserVoucherStatus.UNUSED);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(myVoucherListViewModelProvider);
    ref.listen(myVoucherListViewModelProvider, _onStateChanged);

    // the list in state may still belong to the other tab
    final isThisTab = state.status == _tab.name;

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.myVouchers),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _StatusTabs(value: _tab, onChanged: _selectTab),
            Expanded(child: _buildBody(state, isThisTab)),
            // always shown; "1 / 1" while there is only one page or none
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: AppPaginate(
                currentPage: isThisTab ? state.currentPage : 1,
                totalPage: isThisTab && state.totalPage > 1
                    ? state.totalPage
                    : 1,
                onPageChanged: (page) => _load(page: page),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: AppButton(
                variant: AppButtonVariant.primary,
                onPressed: _openClaimForm,
                child: Text(context.l10n.claimVoucher),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(MyVoucherListState state, bool isThisTab) {
    final hasData = isThisTab && state.myVouchers.isNotEmpty;
    final failed = state.listStatus == MyVoucherListLoadStatus.failure;

    // pull-to-refresh has its own spinner, so skeletons are for a first load
    if (!hasData && !failed && !isThisTab) return const _VoucherSkeleton();

    final Widget content;
    if (hasData) {
      content = _VoucherList(vouchers: state.myVouchers);
    } else if (failed) {
      content = _MessageState(
        icon: LucideIcons.circleAlert,
        title: context.l10n.voucher_load_failed,
        action: AppButton(
          variant: AppButtonVariant.outline,
          onPressed: _refresh,
          child: Text(context.l10n.retry),
        ),
      );
    } else {
      content = _MessageState(
        icon: LucideIcons.ticket,
        title: _tab == UserVoucherStatus.UNUSED
            ? context.l10n.voucher_empty_unused
            : context.l10n.voucher_empty_used,
      );
    }

    // stays scrollable in every state, or pull-to-refresh stops working
    return RefreshIndicator(onRefresh: _refresh, child: content);
  }
}

class _StatusTabs extends StatelessWidget {
  const _StatusTabs({required this.value, required this.onChanged});

  final UserVoucherStatus value;
  final ValueChanged<UserVoucherStatus> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: ShadTabs<UserVoucherStatus>(
        value: value,
        onChanged: onChanged,
        gap: 0,
        tabs: [
          for (final status in UserVoucherStatus.values)
            ShadTab<UserVoucherStatus>(
              value: status,
              child: Text(status.label(context.l10n)),
            ),
        ],
      ),
    );
  }
}

class _VoucherList extends StatelessWidget {
  const _VoucherList({required this.vouchers});

  final List<VoucherResponse> vouchers;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: vouchers.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, i) => _VoucherRow(voucher: vouchers[i]),
    );
  }
}

class _VoucherRow extends StatelessWidget {
  const _VoucherRow({required this.voucher});

  final VoucherResponse voucher;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final notStarted = voucher.startAt.isAfter(DateTime.now());

    return ShadItem.outline(
      media: Icon(
        voucher.voucherTarget == VoucherTarget.ORDER
            ? Icons.shopping_bag_outlined
            : Icons.local_shipping_outlined,
      ),
      title: Text(voucher.voucherName),
      description: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(voucher.voucherCode),
          Text(
            notStarted
                ? l10n.voucher_starts(
                    _dateFormat.format(voucher.startAt.toLocal()),
                  )
                : l10n.voucher_valid_until(
                    _dateFormat.format(voucher.endAt.toLocal()),
                  ),
          ),
          _StatusBadge(voucher: voucher),
        ],
      ),
      actions: AppButton(
        variant: AppButtonVariant.secondary,
        onPressed: () => AppDialog.show<void>(
          context: context,
          builder: (_) => _VoucherDetailDialog(voucher: voucher),
        ),
        child: Text(l10n.detail),
      ),
    );
  }
}

/// Flags a voucher that can't be used; a usable one has no badge.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.voucher});

  final VoucherResponse voucher;

  @override
  Widget build(BuildContext context) {
    final status = UserVoucherStatus.parse(voucher.userVoucherStatus);

    if (status == UserVoucherStatus.USED) {
      return ShadBadge.secondary(
        child: Text(UserVoucherStatus.USED.label(context.l10n)),
      );
    }
    if (voucher.endAt.isBefore(DateTime.now())) {
      return ShadBadge.destructive(
        child: Text(context.l10n.voucher_status_expired),
      );
    }
    return const SizedBox.shrink();
  }
}

class _VoucherDetailDialog extends StatelessWidget {
  const _VoucherDetailDialog({required this.voucher});

  final VoucherResponse voucher;

  Future<void> _copyCode(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: voucher.voucherCode));
    if (!context.mounted) return;
    AppToast.success(context, title: context.l10n.voucher_code_copied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final description = voucher.description?.trim();

    return ShadDialog(
      title: Text(voucher.voucherName),
      description: Text(voucher.voucherCode),
      actions: [
        AppButton(
          variant: AppButtonVariant.outline,
          onPressed: () => _copyCode(context),
          child: Text(l10n.voucher_copy_code),
        ),
        AppButton(
          variant: AppButtonVariant.primary,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.close),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        // long descriptions scroll instead of overflowing the dialog
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 280),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                _StatusBadge(voucher: voucher),
                Text(
                  l10n.voucher_starts(
                    _dateFormat.format(voucher.startAt.toLocal()),
                  ),
                ),
                Text(
                  l10n.voucher_valid_until(
                    _dateFormat.format(voucher.endAt.toLocal()),
                  ),
                ),
                Text(
                  (description == null || description.isEmpty)
                      ? l10n.no_voucher_description
                      : description,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({required this.icon, required this.title, this.action});

  final IconData icon;
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(32, 96, 32, 32),
      children: [
        Icon(icon, size: 32, color: theme.colorScheme.mutedForeground),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
        ),
        if (action != null) ...[
          const SizedBox(height: 24),
          Center(child: action),
        ],
      ],
    );
  }
}

class _VoucherSkeleton extends StatelessWidget {
  const _VoucherSkeleton();

  @override
  Widget build(BuildContext context) {
    final color = ShadTheme.of(context).colorScheme.muted;

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: 4,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const SizedBox(height: 88),
      ),
    );
  }
}
