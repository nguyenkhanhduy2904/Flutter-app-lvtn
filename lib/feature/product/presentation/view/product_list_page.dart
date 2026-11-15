import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/product_list_state.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/product_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/component/app_data_table.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class ProductListPage extends ConsumerStatefulWidget {
  const ProductListPage({super.key});

  @override
  ConsumerState<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends ConsumerState<ProductListPage> {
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

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Product list page"));
  }

  Widget _buildBody(ProductListState state) {
    final hasData = state.products.isNotEmpty;

    switch (state.status) {
      case ProductListLoadStatus.initial:
        return const Center(child: CircularProgressIndicator());

      case ProductListLoadStatus.loading:
        // first load: spinner. Page change: keep the table, it shows its own overlay
        return hasData
            ? _buildProductList(state)
            : const Center(child: CircularProgressIndicator());

      case ProductListLoadStatus.failure:
        // failed page change: keep showing the old rows
        return hasData
            ? _buildProductList(state)
            : Center(
                child: AppButton(
                  label: 'Retry',
                  onPressed: () => ref
                      .read(productListViewModelProvider.notifier)
                      .getProductList(page: state.page),
                ),
              );

      case ProductListLoadStatus.success:
        return _buildProductList(state);
    }
  }

  Widget _buildProductList(ProductListState state) {
    return AppDataTable<ProductSummaryResponse>(
      items: state.products,
      columns: [
        AppDataColumn(title: 'Name', cell: (_, product) => Text(product.name)),
        AppDataColumn(
          title: 'Price',
          width: 100,
          cell: (_, product) => Text(product.unitPrice.toString()),
        ),
        AppDataColumn(
          title: '',
          width: 90,
          cell: (_, product) => ShadButton.ghost(
            onPressed: () async {
              final updated = await context.push<bool>(
                '/product',
                extra: product,
              );

              if (updated == true) {
                ref.read(productListViewModelProvider.notifier).getProductList();
              }
            },
            child: const Text('Edit'),
          ),
        ),
      ],
      page: state.page,
      pageSize: state.pageSize,
      totalItems: state.totalItems,
      onPageChanged: (p) => ref
          .read(productListViewModelProvider.notifier)
          .getProductList(page: p),
      isLoading: state.status == ProductListLoadStatus.loading,
    );
  }

  // Future<void> _openProductForm([ProductSummaryResponse? product]) async {
  //   final saved = await context.push<bool>(
  //     product == null ? '/product/new' : '/product/${product.id}',
  //   );
  //
  //   if (saved == true) {
  //     final s = ref.read(productListViewModelProvider);
  //     ref
  //         .read(productListViewModelProvider.notifier)
  //         .getProductList(page: s.page); // stay on the same page
  //   }
  // }
}
