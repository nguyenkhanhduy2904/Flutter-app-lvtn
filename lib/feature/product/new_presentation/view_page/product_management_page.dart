import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:go_router/go_router.dart';

class ProductManagementPage extends ConsumerStatefulWidget {
  const ProductManagementPage({super.key});
  @override
  ConsumerState<ProductManagementPage> createState() =>
      _ProductManagementPageState();
}

class _ProductManagementPageState extends ConsumerState<ProductManagementPage> {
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
    return Scaffold(
      appBar: AppAppBar(title: "Product management", leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.status == ProductListLoadStatus.loading,
        child: Column(
          children: [
            AppButton(
              variant: AppButtonVariant.primary,
              onPressed: () async {
                final result = await context.push<bool>("/product-form");

                if (result == true && mounted) {
                  ref
                      .read(productListViewModelProvider.notifier)
                      .getProductList();
                }
              },
              child: Text("Create new product"),
            ),

            Expanded(child: _buildBody(state)),
          ],
        ),
      ),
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
            child: const Text("Retry"),
          ),
        );

      case ProductListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildProductList(ProductListState state) {
    final columns = [
      AppTableColumn<ProductSummaryResponse>(
        title: "Image",
        builder: (product) => SizedBox(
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
      AppTableColumn<ProductSummaryResponse>(
        title: "Name",
        builder: (product) => Text(product.name),
      ),
      AppTableColumn<ProductSummaryResponse>(
        title: "Status",
        builder: (product) => Text(product.status.toString()),
      ),
      AppTableColumn<ProductSummaryResponse>(
        title: "Price",
        builder: (product) => Text(product.unitPrice.toString()),
      ),
    ];

    return AppTable(items: state.productList, columns: columns);
  }
}
