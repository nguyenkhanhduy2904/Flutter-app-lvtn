import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductManagementPage extends ConsumerStatefulWidget {
  const ProductManagementPage({super.key});
  @override
  ConsumerState<ProductManagementPage> createState() =>
      _ProductManagementPageState();
}

class _ProductManagementPageState extends ConsumerState<ProductManagementPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(productListViewModelProvider.notifier).getProductList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productListViewModelProvider);
    final vm = ref.read(productListViewModelProvider.notifier);
    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_products,
        leading: AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ShadIconButton(
              icon: const Icon(LucideIcons.plus),
              onPressed: () async {
                final result = await context.push<bool>("/product-form");

                if (result == true && mounted) {
                  ref
                      .read(productListViewModelProvider.notifier)
                      .getProductList();
                }
              },
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == ProductListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
    );
  }

  Widget _buildBody(ProductListState state) {
    switch (state.status) {
      case ProductListLoadStatus.loading:
      case ProductListLoadStatus.success:
        return _buildProductList(state);

      case ProductListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () {
              ref
                  .read(productListViewModelProvider.notifier)
                  .getProductList(page: state.page);
            },
            child: Text(l10n.retry),
          ),
        );

      case ProductListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildProductList(ProductListState state) {
    final columns = [
      AppTableColumn<ProductSummaryResponse>(
        title: l10n.image,
        builder: (product) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            width: 64,
            height: 64,
            child: product.thumbnailImageUrl == null
                ? const Icon(Icons.image_not_supported)
                : CachedNetworkImage(
                    imageUrl: product.thumbnailImageUrl!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.broken_image),
                  ),
          ),
        ),
      ),

      AppTableColumn<ProductSummaryResponse>(
        title: l10n.name,
        builder: (product) => Text(
          product.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
        ),
      ),
      AppTableColumn<ProductSummaryResponse>(
        title: l10n.status,
        builder: (product) {
          final status = product.status;

          final color = switch (status) {
            ProductStatus.ACTIVE => Colors.green,
            ProductStatus.INACTIVE => Colors.grey,
          };

          return Text(
            status.name,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<ProductSummaryResponse>(
        title: l10n.price,
        builder: (product) => Text(CurrencyFormatter.format(product.unitPrice)),
      ),
      AppTableColumn<ProductSummaryResponse>(
        title: l10n.action,
        builder: (product) => IconButton(
          onPressed: () {},
          icon: const Icon(Icons.edit, size: 18),
          tooltip: l10n.edit,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          visualDensity: VisualDensity.compact,
        ),
      ),
    ];

    return AppTable(items: state.productList, columns: columns);
  }

  Widget _buildPaginate(ProductListViewModel vm, ProductListState state) {
    if (state.status != ProductListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getProductList(page: page);
      },
    );
  }
}
