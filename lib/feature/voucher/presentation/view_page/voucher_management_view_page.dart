import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/state/voucher_list_state.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_model/voucher_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class VoucherManagementViewPage extends ConsumerStatefulWidget {
  const VoucherManagementViewPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VoucherManagementViewPage();
}

class _VoucherManagementViewPage
    extends ConsumerState<VoucherManagementViewPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(voucherListViewModelProvider.notifier).getVouchers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(voucherListViewModelProvider);
    final vm = ref.read(voucherListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_vouchers,
        leading: AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                _openCreateVoucher();
              },
              icon: Icon(LucideIcons.plus),
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.listStatus == VoucherListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
    );
  }

  Widget _buildBody(VoucherListState state) {
    // final hasData = state.tags.isNotEmpty;

    switch (state.listStatus) {
      case VoucherListLoadStatus.loading:
      case VoucherListLoadStatus.success:
        return _buildTagList(state);
      case VoucherListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => {
              ref
                  .read(voucherListViewModelProvider.notifier)
                  .getVouchers(page: state.currentPage),
            },
            child: Text(l10n.retry),
          ),
        );

      case VoucherListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTagList(VoucherListState state) {
    final columns = [
      AppTableColumn<VoucherResponse>(
        title: l10n.name,
        width: 200,
        builder: (voucher) => Text(
          voucher.voucherName,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      AppTableColumn<VoucherResponse>(
        title: l10n.status,
        builder: (voucher) {
          final status = voucher.voucherStatus;

          final color = switch (status) {
            "ACTIVE" => Colors.green,
            "INACTIVE" => Colors.grey,

            _ => Colors.grey, // Default fallback
          };

          return Text(
            status,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<VoucherResponse>(
        title: l10n.action,
        builder: (tag) => IconButton(
          onPressed: () {
            // _openTagForm(tag: tag);
          },
          icon: Icon(Icons.edit),
        ),
      ),
    ];

    return SizedBox(
      width: double.infinity,
      child: AppTable(items: state.vouchers, columns: columns),
    );
  }

  Widget _buildPaginate(VoucherListViewModel vm, VoucherListState state) {
    if (state.listStatus != VoucherListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.currentPage,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getVouchers(page: page);
      },
    );
  }

  Future<void> _openCreateVoucher() async {
    final result = await context.push<bool>('/voucher-create');

    if (result == true) {
      // Voucher was successfully created.
      ref.read(voucherListViewModelProvider.notifier).getVouchers();
    }
  }
}
