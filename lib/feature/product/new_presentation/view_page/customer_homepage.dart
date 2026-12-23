import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/homepage_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/homepage_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_search_box.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_card.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const double _kPagePadding = 16;
const double _kSectionGap = 32;

/// Start loading the next page of products this far before the list ends.
const double _kLoadMoreDistance = 400;

class CustomerHomepage extends ConsumerStatefulWidget {
  const CustomerHomepage({super.key});
  @override
  ConsumerState<CustomerHomepage> createState() => _CustomerHomepageState();
}

class _CustomerHomepageState extends ConsumerState<CustomerHomepage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_maybeLoadMore);
    Future.microtask(() {
      ref.read(homepageViewModelProvider.notifier).loadPage();
      ref.read(authViewModelProvider.notifier).restoreSession();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Appends the next page of products when the user is near the end of the
  /// list. Also runs after every state change, so a page that is too short to
  /// scroll (or had only hidden items) keeps loading until there is content.
  void _maybeLoadMore() {
    if (!mounted || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions) return;
    if (position.extentAfter > _kLoadMoreDistance) return;

    final state = ref.read(homepageViewModelProvider);
    // after a failure the user retries from the footer; no automatic loop
    if (state.productsLoadMoreStatus == ProductListLoadStatus.failure) return;

    ref.read(homepageViewModelProvider.notifier).loadMoreProducts();
  }

  void _onStateChanged(HomepageState? previous, HomepageState next) {
    if (previous?.tagsLoadMoreStatus != TagListLoadStatus.failure &&
        next.tagsLoadMoreStatus == TagListLoadStatus.failure) {
      AppToast.error(context, title: context.l10n.home_more_tags_failed);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeLoadMore());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homepageViewModelProvider);
    final vm = ref.read(homepageViewModelProvider.notifier);
    ref.listen(homepageViewModelProvider, _onStateChanged);

    final theme = ShadTheme.of(context);
    // Tags that are not loaded (or not active) simply don't show on cards.
    final tagNames = {for (final t in state.tags) t.id: t.name};

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: vm.loadPage,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              const SliverToBoxAdapter(child: _HomeHeader()),
              PinnedHeaderSliver(
                child: ColoredBox(
                  color: theme.colorScheme.background,
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(
                      _kPagePadding,
                      4,
                      _kPagePadding,
                      12,
                    ),
                    child: ProductSearchBox(),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: _FeaturedBand(
                  children: [
                    _ProductRail(
                      title: context.l10n.best_sell,
                      status: state.bestSellStatus,
                      items: state.bestSell,
                      tagNames: tagNames,
                      onRetry: vm.getBestSellers,
                    ),
                    _ProductRail(
                      title: context.l10n.new_arrival,
                      status: state.newArriveStatus,
                      items: state.newArrive,
                      tagNames: tagNames,
                      onRetry: vm.getNewArrivals,
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: _SectionTitle(title: context.l10n.allProducts),
              ),
              SliverToBoxAdapter(
                child: _TagChips(state: state, vm: vm),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              ..._buildProducts(state, vm, tagNames),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildProducts(
    HomepageState state,
    HomepageViewModel vm,
    Map<String, String> tagNames,
  ) {
    final l10n = context.l10n;
    final isLoading =
        state.productListStatus == ProductListLoadStatus.loading ||
        state.productListStatus == ProductListLoadStatus.initial;
    final isEmpty = state.products.isEmpty;

    void retry() => vm.getProductList(
      tagIds: state.selectedTagIds.isEmpty ? null : state.selectedTagIds,
    );

    if (isEmpty && state.productListStatus == ProductListLoadStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: _MessageState(
            icon: LucideIcons.circleAlert,
            title: l10n.load_product_fail,
            action: AppButton(
              variant: AppButtonVariant.outline,
              onPressed: retry,
              child: Text(l10n.retry),
            ),
          ),
        ),
      ];
    }

    if (isEmpty && isLoading) {
      return [
        _ProductGrid(count: 6, itemBuilder: (_, _) => const _CardSkeleton()),
      ];
    }

    if (isEmpty && !state.hasMoreProducts) {
      return [
        SliverToBoxAdapter(
          child: _MessageState(
            icon: LucideIcons.utensils,
            title: l10n.no_product,
          ),
        ),
      ];
    }

    return [
      // dims the old list while a new filter or a refresh is loading
      SliverAnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: state.productListStatus == ProductListLoadStatus.loading
            ? 0.5
            : 1,
        sliver: _ProductGrid(
          count: state.products.length,
          itemBuilder: (context, index) =>
              _productCard(context, state.products[index], tagNames),
        ),
      ),
      SliverToBoxAdapter(
        child: _ProductsFooter(state: state, vm: vm),
      ),
    ];
  }
}

Widget _productCard(
  BuildContext context,
  ProductSummaryResponse product,
  Map<String, String> tagNames,
) {
  return ProductCard(
    name: product.name,
    price: product.unitPrice,
    tags: [
      for (final id in product.tagIds)
        if (tagNames[id] != null) tagNames[id]!,
    ],
    onPressed: () => context.push('/product/${product.id}'),
    image: (product.thumbnailImageUrl?.isNotEmpty ?? false)
        ? NetworkImage(product.thumbnailImageUrl!)
        : null,
  );
}

// ───────────────────────────── Header ─────────────────────────────

class _HomeHeader extends ConsumerWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;
    final auth = ref.watch(authViewModelProvider);
    final isAuthenticated = auth.authStatus == AuthStatus.authenticate;
    final name = auth.userInfo?.displayName.trim();

    final welcome = isAuthenticated && name != null && name.isNotEmpty
        ? l10n.home_welcome_user(name)
        : l10n.home_welcome;

    return Padding(
      padding: const EdgeInsets.fromLTRB(_kPagePadding, 12, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              welcome,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.h4,
            ),
          ),
          if (isAuthenticated)
            const _CartButton()
          else
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: AppButton(
                variant: AppButtonVariant.ghost,
                onPressed: () => context.go('/login'),
                child: Text(l10n.login),
              ),
            ),
        ],
      ),
    );
  }
}

class _CartButton extends ConsumerWidget {
  const _CartButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // total quantity, not the number of cart lines; rebuilds on any cart change
    final count = ref.watch(
      cartViewModelProvider.select(
        (items) => items.fold<int>(0, (sum, item) => sum + item.quantity),
      ),
    );
    final label = context.l10n.yourCart;

    return Semantics(
      button: true,

      label: count > 0 ? '$label ($count)' : label,
      excludeSemantics: true,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ShadIconButton.ghost(
            icon: const Icon(LucideIcons.shoppingCart),
            onPressed: () => context.push('/cart'),
          ),
          if (count > 0)
            Positioned(
              top: 0,
              right: 0,
              child: IgnorePointer(
                child: ShadBadge(
                  backgroundColor: ShadTheme.of(
                    context,
                  ).colorScheme.destructive,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(count > 99 ? '99+' : '$count'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Sections ─────────────────────────────

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        _kPagePadding,
        _kSectionGap,
        _kPagePadding,
        12,
      ),
      child: Text(
        title,
        style: theme.textTheme.large.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// One soft red wash behind both rails. It is built from a few radial glows
/// that sit in different corners with different reach and strength, then
/// faded out vertically, so it has no edge and is not symmetric.
class _FeaturedBand extends StatelessWidget {
  const _FeaturedBand({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    // red reads stronger on dark backgrounds, so it gets less alpha there
    final strength = theme.brightness == Brightness.dark ? 0.7 : 1.0;

    DecoratedBox glow(Alignment center, double radius, double alpha) {
      final color = theme.colorScheme.destructive;
      return DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: center,
            radius: radius,
            colors: [
              color.withValues(alpha: alpha * strength),
              color.withValues(alpha: 0),
            ],
          ),
        ),
      );
    }

    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black, Colors.transparent],
                stops: [0, 0.22, 1],
              ).createShader(bounds),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // strongest, wide, top left
                  glow(const Alignment(-1.1, -0.55), 1.3, 0.12),
                  // medium, tighter, lower right
                  glow(const Alignment(1.15, 0.45), 0.85, 0.08),
                  // a faint hint, top right
                  glow(const Alignment(0.9, -0.9), 0.5, 0.04),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ],
    );
  }
}

/// Horizontal card list that bounces at the ends and fades out on the right
/// while more cards are hidden, so it reads as scrollable.
class _FadingRail extends StatefulWidget {
  const _FadingRail({
    required this.height,
    required this.itemCount,
    required this.itemBuilder,
  });

  static const double _fadeWidth = 32;

  final double height;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  State<_FadingRail> createState() => _FadingRailState();
}

class _FadingRailState extends State<_FadingRail> {
  final _controller = ScrollController();
  double _fade = 0; // 0 = nothing hidden to the right, 1 = full fade

  @override
  void initState() {
    super.initState();
    _controller.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void didUpdateWidget(_FadingRail oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _update() {
    if (!mounted || !_controller.hasClients) return;
    final position = _controller.position;
    if (!position.hasContentDimensions) return;
    final fade = (position.extentAfter / _FadingRail._fadeWidth).clamp(
      0.0,
      1.0,
    );
    if (fade != _fade) setState(() => _fade = fade);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final start = 1 - _FadingRail._fadeWidth / constraints.maxWidth;
          return ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                Colors.black,
                Colors.black,
                Colors.black.withValues(alpha: 1 - _fade),
              ],
              stops: [0, start, 1],
            ).createShader(bounds),
            child: ListView.separated(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
              itemCount: widget.itemCount,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: widget.itemBuilder,
            ),
          );
        },
      ),
    );
  }
}

/// Horizontal list (Best sellers / New arrivals). Each one has its own state,
/// so one failing or loading never affects the others.
class _ProductRail extends StatelessWidget {
  const _ProductRail({
    required this.title,
    required this.status,
    required this.items,
    required this.tagNames,
    required this.onRetry,
  });

  /// Shows about 2.3 cards, so the next one always peeks in.
  static double _cardWidthFor(double screenWidth) =>
      ((screenWidth - 2 * _kPagePadding + 4) / 2.3).clamp(140.0, 200.0);

  final String title;
  final ProductListLoadStatus status;
  final List<ProductSummaryResponse> items;
  final Map<String, String> tagNames;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final cardWidth = _cardWidthFor(MediaQuery.sizeOf(context).width);
    final cardHeight = ProductCard.heightFor(
      cardWidth,
      MediaQuery.textScalerOf(context),
    );
    final isPending =
        status == ProductListLoadStatus.initial ||
        status == ProductListLoadStatus.loading;

    final Widget content;
    if (status == ProductListLoadStatus.failure) {
      content = _SectionError(onRetry: onRetry);
    } else if (items.isEmpty && !isPending) {
      return const SizedBox.shrink(); // nothing to show: hide the whole section
    } else {
      final count = items.isEmpty ? 3 : items.length;
      content = _FadingRail(
        height: cardHeight,
        itemCount: count,
        itemBuilder: (context, index) => SizedBox(
          width: cardWidth,
          child: items.isEmpty
              ? const _CardSkeleton()
              : _productCard(context, items[index], tagNames),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(title: title),
        content,
      ],
    );
  }
}

class _SectionError extends StatelessWidget {
  const _SectionError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
      child: Row(
        children: [
          Expanded(
            child: Text(l10n.load_product_fail, style: theme.textTheme.muted),
          ),
          const SizedBox(width: 12),
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: onRetry,
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Tag chips ─────────────────────────────

class _TagChips extends StatelessWidget {
  const _TagChips({required this.state, required this.vm});

  final HomepageState state;
  final HomepageViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final height = MediaQuery.textScalerOf(context).scale(40);

    if (state.tags.isEmpty) {
      final isPending =
          state.tagListLoadStatus == TagListLoadStatus.initial ||
          state.tagListLoadStatus == TagListLoadStatus.loading;
      // chips are optional: when tags fail or there are none, show nothing
      if (!isPending) return const SizedBox.shrink();

      return SizedBox(
        height: height,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
          itemCount: 4,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, _) => const Center(
            child: _SkeletonBox(width: 64, height: 32, radius: 8),
          ),
        ),
      );
    }

    final selected = state.selectedTagIds;
    final loadingMore = state.tagsLoadMoreStatus == TagListLoadStatus.loading;

    Widget chip({
      required String label,
      required bool isSelected,
      required VoidCallback onPressed,
    }) {
      final text = Text(label, maxLines: 1);
      return Center(
        child: Semantics(
          selected: isSelected,
          child: isSelected
              ? ShadButton(
                  size: ShadButtonSize.sm,
                  onPressed: onPressed,
                  child: text,
                )
              : ShadButton.outline(
                  size: ShadButtonSize.sm,
                  onPressed: onPressed,
                  child: text,
                ),
        ),
      );
    }

    return SizedBox(
      height: height,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
        children: [
          chip(
            label: l10n.home_tag_all,
            isSelected: selected.isEmpty,
            onPressed: () {
              if (selected.isNotEmpty) vm.getProductList();
            },
          ),
          for (final tag in state.tags) ...[
            const SizedBox(width: 8),
            chip(
              label: tag.name,
              isSelected: selected.contains(tag.id),
              // tapping the active tag again goes back to all products
              onPressed: () => selected.contains(tag.id)
                  ? vm.getProductList()
                  : vm.getProductList(tagIds: [tag.id]),
            ),
          ],
          if (state.hasMoreTags) ...[
            const SizedBox(width: 8),
            Center(
              child: Semantics(
                button: true,
                label: l10n.home_more_tags,
                excludeSemantics: true,
                child: ShadButton.outline(
                  size: ShadButtonSize.sm,
                  onPressed: loadingMore ? null : vm.loadMoreTags,
                  child: loadingMore
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(LucideIcons.ellipsis, size: 16),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ───────────────────────────── Products grid ─────────────────────────────

/// Lazily built grid. Columns follow the width; the row height follows the
/// card's own measure ([ProductCard.heightFor]) so text scaling cannot
/// overflow it.
class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.count, required this.itemBuilder});

  static const double _maxColumnWidth = 200;
  static const double _spacing = 12;

  final int count;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: _kPagePadding),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final columns = (width / _maxColumnWidth).ceil().clamp(2, 6);
          final itemWidth = (width - (columns - 1) * _spacing) / columns;

          return SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: _spacing,
              mainAxisSpacing: _spacing + 4,
              mainAxisExtent: ProductCard.heightFor(itemWidth, textScaler),
            ),
            itemCount: count,
            itemBuilder: itemBuilder,
          );
        },
      ),
    );
  }
}

/// Under the grid: spinner while the next page loads, retry when it failed.
class _ProductsFooter extends StatelessWidget {
  const _ProductsFooter({required this.state, required this.vm});

  final HomepageState state;
  final HomepageViewModel vm;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;

    if (state.productsLoadMoreStatus == ProductListLoadStatus.loading ||
        (state.hasMoreProducts &&
            state.productsLoadMoreStatus != ProductListLoadStatus.failure)) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (state.productsLoadMoreStatus == ProductListLoadStatus.failure) {
      return Padding(
        padding: const EdgeInsets.all(_kPagePadding),
        child: Column(
          children: [
            Text(l10n.home_more_products_failed, style: theme.textTheme.muted),
            const SizedBox(height: 12),
            AppButton(
              variant: AppButtonVariant.outline,
              onPressed: vm.loadMoreProducts,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

// ───────────────────────────── Placeholders ─────────────────────────────

class _MessageState extends StatelessWidget {
  const _MessageState({required this.icon, required this.title, this.action});

  final IconData icon;
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Column(
        children: [
          Icon(icon, size: 32, color: theme.colorScheme.mutedForeground),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
          ),
          if (action != null) ...[const SizedBox(height: 24), action!],
        ],
      ),
    );
  }
}

/// Stands in for a [ProductCard] while data loads: same image ratio, then two
/// lines of text.
class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 4 / 3,
          child: _SkeletonBox(width: double.infinity, height: double.infinity),
        ),
        SizedBox(height: 12),
        _SkeletonBox(width: 120, height: 14),
        SizedBox(height: 8),
        _SkeletonBox(width: 64, height: 14),
      ],
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  const _SkeletonBox({
    required this.width,
    required this.height,
    this.radius = 12,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.muted,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}
