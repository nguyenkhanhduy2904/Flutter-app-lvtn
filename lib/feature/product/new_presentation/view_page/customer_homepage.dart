import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/homepage_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/homepage_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_search_box.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_bottom_nav.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_card.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_item.dart';
import 'package:go_router/go_router.dart';

class CustomerHomepage extends ConsumerStatefulWidget {
  const CustomerHomepage({super.key});
  @override
  ConsumerState<CustomerHomepage> createState() => _CustomerHomepageState();
}

class _CustomerHomepageState extends ConsumerState<CustomerHomepage> {
  final searchController = TextEditingController();

  // Horizontal card sizing (same 0.6 aspect ratio as the grid)
  static const double _hCardWidth = 160;
  static const double _hCardHeight = _hCardWidth / 0.6;

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(homepageViewModelProvider.notifier).loadPage();
      ref.read(authViewModelProvider.notifier).restoreSession();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homepageViewModelProvider);
    final authState = ref.watch(authViewModelProvider);
    final List<Widget> appBarWidget = [];

    if (authState.authStatus == AuthStatus.authenticate) {
      appBarWidget.addAll([
        IconButton(
          onPressed: () => context.push("/cart"),
          icon: const Icon(Icons.shopping_cart_outlined),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
      ]);
    } else {
      appBarWidget.addAll([
        AppButton(
          variant: AppButtonVariant.primary,
          onPressed: () => context.go("/login"),
          child: Text(l10n.login),
        ),
        const SizedBox(width: 20),
      ]);
    }

    return Scaffold(
      appBar: AppAppBar(title: l10n.homepage, actions: appBarWidget),
      body: _buildBody(state),
    );
  }

  // ───────────────────────── Body ─────────────────────────

  Widget _buildBody(HomepageState state) {
    final isLoading =
        state.productListStatus == ProductListLoadStatus.loading ||
        state.tagListLoadStatus == TagListLoadStatus.loading ||
        state.bestSellStatus == ProductListLoadStatus.loading ||
        state.newArriveStatus == ProductListLoadStatus.loading;
    // final scheme = Theme.of(context).colorScheme;

    return AppLoadingOverlay(
      isLoading: isLoading,
      child: RefreshIndicator(
        onRefresh: () =>
            ref.read(homepageViewModelProvider.notifier).loadPage(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: _buildSearchBar(state),
              ),
              _buildHorizontalSection(
                title: l10n.best_sell,
                status: state.bestSellStatus,
                items: state.bestSell,
                state: state,
              ),
              _buildHorizontalSection(
                title: l10n.new_arrival,
                status: state.newArriveStatus,
                items: state.newArrive,
                state: state,
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionTitle(l10n.all_products),
                    _buildProductList(state),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── Search ─────────────────────────

  Widget _buildSearchBar(HomepageState state) => const ProductSearchBox();

  // ───────────────────────── Sections ─────────────────────────

  Widget _buildSectionTitle(
    String title, {
    Color? color,
    VoidCallback? onSeeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(foregroundColor: color),
              child: Text(l10n.see_all),
            ),
        ],
      ),
    );
  }

  /// Reusable horizontally scrolling section (Best Sellers / New Arrivals).
  Widget _buildHorizontalSection({
    required String title,
    required ProductListLoadStatus status,
    required List<ProductSummaryResponse> items,
    required HomepageState state,
  }) {
    final isPending =
        status == ProductListLoadStatus.initial ||
        status == ProductListLoadStatus.loading;

    Widget content;
    if (status == ProductListLoadStatus.failure) {
      content = _sectionError();
    } else if (isPending && items.isEmpty) {
      content = const SizedBox(height: _hCardHeight); // overlay covers this
    } else if (items.isEmpty) {
      return const SizedBox.shrink(); // hide section and its separator
    } else {
      content = SizedBox(
        height: _hCardHeight,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, index) => SizedBox(
            width: _hCardWidth,
            child: _buildProductCard(items[index], state),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: _buildSectionTitle(title),
        ),
        content,
        const AppSeparator(
          direction: SeparatorDirection.horizontal,
          margin: EdgeInsets.only(top: 16),
        ),
      ],
    );
  }

  Widget _sectionError() {
    return SizedBox(
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(l10n.load_product_fail, textAlign: TextAlign.center),
          TextButton(
            onPressed: () =>
                ref.read(homepageViewModelProvider.notifier).loadPage(),
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── All products grid ─────────────────────────

  Widget _buildProductList(HomepageState state) {
    if (state.productListStatus == ProductListLoadStatus.failure) {
      return Center(child: Text(state.productsError ?? l10n.load_product_fail));
    }

    if (state.products.isEmpty) {
      return Center(child: Text(l10n.no_product));
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.6,
      ),
      itemCount: state.products.length,
      itemBuilder: (context, index) =>
          _buildProductCard(state.products[index], state),
    );
  }

  // ───────────────────────── Shared card ─────────────────────────

  Widget _buildProductCard(
    ProductSummaryResponse product,
    HomepageState state,
  ) {
    final productTags = state.tags
        .where((tag) => product.tagIds.contains(tag.id))
        .map((tag) => Text(tag.name))
        .toList();

    return ProductCard(
      name: product.name,
      price: product.unitPrice,
      tag: productTags,
      onPressed: () => context.push('/product/${product.id}'),
      image: (product.thumbnailImageUrl?.isNotEmpty ?? false)
          ? NetworkImage(product.thumbnailImageUrl!)
          : null,
    );
  }
}
