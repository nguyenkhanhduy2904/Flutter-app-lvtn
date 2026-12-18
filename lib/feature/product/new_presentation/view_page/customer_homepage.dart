import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/homepage_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/homepage_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_bottom_nav.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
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
  Widget build(BuildContext context) {
     

    final state = ref.watch(homepageViewModelProvider);
    final authState = ref.watch(authViewModelProvider);
    final List<Widget> appBarWidget = [];
    if (authState.authStatus == AuthStatus.authenticate) {
      appBarWidget.addAll([
        IconButton(
          onPressed: () {
            context.push("/cart");
          },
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
          onPressed: () {
            context.go("/login");
          },
          child: Text(l10n.login),
        ),
        SizedBox(width: 20),
      ]);
    }

    return Scaffold(
      appBar: AppAppBar(title: l10n.homepage, actions: appBarWidget),
      body: _buildBody(state),
      // bottomNavigationBar: AppBottomNav(
      //   currentIndex: 0,
      //   onDestinationSelected: (index) {},
      // ),
    );
  }

  Widget _buildBody(HomepageState state) {
    return AppLoadingOverlay(
      isLoading:
          state.productListStatus == ProductListLoadStatus.loading ||
          state.tagListLoadStatus == TagListLoadStatus.loading,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_buildSearchBar(state), _buildProductList(state)],
        ),
      ),
    );
  }

  Widget _buildSearchBar(HomepageState state) {
    return AppInputField(
      controller: searchController,
      placeholder: l10n.what_you_want_today,
      trailingIcon: SizedBox(
        width: 24,
        height: 24,

        child: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
          icon: Icon(Icons.search),
        ),
      ),
    );
  }

  Widget _buildProductList(HomepageState state) {
    if (state.productListStatus == ProductListLoadStatus.failure) {
      return Center(
        child: Text(state.productsError ?? l10n.load_product_fail),
      );
    }

    if (state.products.isEmpty) {
      return Center(child: Text(l10n.no_product));
    }

    // final tagWidgets = state.tags.map((tag) => Text(tag.name)).toList();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.6,
      ),
      itemCount: state.products.length,
      itemBuilder: (context, index) {
        final product = state.products[index];

        final productTags = state.tags
            .where((tag) => product.tagIds.contains(tag.id))
            .map((tag) => Text(tag.name))
            .toList();

        return ProductCard(
          name: product.name,
          price: product.unitPrice.toString(),
          tag: productTags,
          onPressed: () {
            context.push('/product/${product.id}');
          },
          image: (product.thumbnailImageUrl?.isNotEmpty ?? false)
              ? NetworkImage(product.thumbnailImageUrl!)
              : null,
        );
      },
    );
  }
}
