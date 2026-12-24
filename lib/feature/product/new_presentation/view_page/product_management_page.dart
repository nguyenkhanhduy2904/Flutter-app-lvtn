import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_filter_bar.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_item.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const double _kPagePadding = 16;
const double _kPriceWidth = 72;
const double _kActionWidth = 40;

class ProductManagementPage extends ConsumerStatefulWidget {
  const ProductManagementPage({super.key});
  @override
  ConsumerState<ProductManagementPage> createState() =>
      _ProductManagementPageState();
}

class _ProductManagementPageState extends ConsumerState<ProductManagementPage> {
  // the applied filter; paging and retry reuse it, not half-typed input
  String? _searchName;
  List<String> _tagIds = const [];

  // kept here because state.page only moves once a request succeeds
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();

    Future.microtask(() => _load(1));
  }

  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(productListViewModelProvider.notifier)
        .getProductList(
          searchName: _searchName,
          tagIds: _tagIds.isEmpty ? null : _tagIds,
          page: page,
        );
  }

  void _search(String? name, List<String> tagIds) {
    _searchName = name;
    _tagIds = tagIds;
    _load(1);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productListViewModelProvider);
    final l10n = context.l10n;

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
                if (!mounted) return;

                // the create page shares the tag list and may have searched it
                ref.read(tagListViewModelProvider.notifier).getTagList();
                if (result == true) _load(1);
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          ProductFilterBar(
            isLoading: state.status == ProductListLoadStatus.loading,
            onSearch: _search,
          ),
          // only the list is blocked while loading, the filter stays usable
          Expanded(
            child: AppLoadingOverlay(
              isLoading: state.status == ProductListLoadStatus.loading,
              child: SizedBox.expand(child: _buildBody(state)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(state)),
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
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case ProductListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildProductList(ProductListState state) {
    final products = state.productList;
    final isLoading = state.status == ProductListLoadStatus.loading;

    return Column(
      children: [
        if (products.isNotEmpty) const _ProductListHeader(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => _load(state.page),
            child: ListView.separated(
              // an empty list stays scrollable, so pull-to-refresh works
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: _kPagePadding,
                vertical: 8,
              ),
              itemCount: products.isEmpty ? 1 : products.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (products.isNotEmpty) {
                  final product = products[index];
                  return _ProductRow(
                    key: ValueKey(product.id),
                    product: product,
                    onEdit: (section) => _edit(product.id, section),
                  );
                }
                // nothing to report until the first response is in
                if (isLoading) return const SizedBox.shrink();
                return Center(child: Text(context.l10n.noDataAvailable));
              },
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _edit(String id, ProductCreateStep section) async {
    final saved = await context.push<bool>('/product-form/$id/${section.name}');
    if (!mounted) return;

    // the edit page shares the tag list and may have searched it
    ref.read(tagListViewModelProvider.notifier).getTagList();
    if (saved == true) _load(_requestedPage);
  }

  Widget _buildPaginate(ProductListState state) {
    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      enabled: state.status == ProductListLoadStatus.success,
      onPageChanged: _load,
    );
  }
}

/// Column labels, lined up with [_ProductRow].
class _ProductListHeader extends StatelessWidget {
  const _ProductListHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = ShadTheme.of(context).textTheme.muted;

    Widget label(String text, TextAlign align) => Text(
      text,
      style: style,
      textAlign: align,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );

    return Padding(
      // the row's own padding (16) and border (1) on top of the page padding
      padding: const EdgeInsets.symmetric(horizontal: _kPagePadding + 17),
      child: Row(
        children: [
          Expanded(child: Text(l10n.name, style: style)),
          SizedBox(
            width: _kPriceWidth,
            child: label(l10n.price, TextAlign.right),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: _kActionWidth,
            child: label(l10n.action, TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  const _ProductRow({super.key, required this.product, required this.onEdit});

  final ProductSummaryResponse product;
  final ValueChanged<ProductCreateStep> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = ShadTheme.of(context).colorScheme;

    // different shapes, so the state doesn't rely on color alone
    final (icon, color, status) = switch (product.status) {
      ProductStatus.ACTIVE => (
        LucideIcons.circleCheck,
        colors.positive,
        l10n.active2,
      ),
      ProductStatus.INACTIVE => (
        LucideIcons.circleOff,
        colors.mutedForeground,
        l10n.inactive2,
      ),
    };

    return ProductItem(
      name: product.name,
      imageUrl: product.thumbnailImageUrl,
      price: CurrencyFormatter.format(product.unitPrice),
      priceWidth: _kPriceWidth,
      statusIcon: Tooltip(
        message: status,
        child: Icon(icon, size: 16, color: color),
      ),
      trailing: SizedBox(
        width: _kActionWidth,
        child: _EditMenu(onSelected: onEdit),
      ),
    );
  }
}

/// The three dots on a row: which part of the product to edit.
class _EditMenu extends StatefulWidget {
  const _EditMenu({required this.onSelected});

  final ValueChanged<ProductCreateStep> onSelected;

  @override
  State<_EditMenu> createState() => _EditMenuState();
}

class _EditMenuState extends State<_EditMenu> {
  final _controller = ShadContextMenuController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget item(ProductCreateStep section, IconData icon, String label) =>
        ShadContextMenuItem(
          leading: Icon(icon, size: 16),
          onPressed: () => widget.onSelected(section),
          child: Text(label),
        );

    return ShadContextMenu(
      controller: _controller,
      constraints: const BoxConstraints(minWidth: 160),
      items: [
        item(ProductCreateStep.basics, LucideIcons.info, l10n.basics),
        item(
          ProductCreateStep.images,
          LucideIcons.image,
          l10n.create_step_images,
        ),
        item(
          ProductCreateStep.options,
          LucideIcons.listChecks,
          l10n.create_step_options,
        ),
        item(
          ProductCreateStep.sizes,
          LucideIcons.ruler,
          l10n.create_step_sizes,
        ),
      ],
      child: ShadIconButton.ghost(
        icon: Icon(
          LucideIcons.ellipsisVertical,
          size: 16,
          semanticLabel: l10n.edit,
        ),
        onPressed: _controller.toggle,
      ),
    );
  }
}
