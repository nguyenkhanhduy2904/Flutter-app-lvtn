import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_detail_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_detail_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_image_carousel.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({super.key, required this.productId});
  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
  final String productId;
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  String _formatPrice(Decimal value) => _currency.format(value.toDouble());
  final noteController = TextEditingController();
  final _currency = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(productDetailViewModelProvider.notifier)
          .getProductDetail(id: widget.productId);
    });
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productDetailViewModelProvider);

    return Scaffold(
      appBar: AppAppBar(title: "Product Detail", leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.status == ProductInfoLoadStatus.loading,
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(ProductDetailState state) {
    if (state.status == ProductInfoLoadStatus.loading) {
      return const SizedBox.shrink();
    }
    if (state.errorMessage != null) {
      return Center(child: Text(state.errorMessage!));
    }
    final product = state.product;
    if (product == null) {
      return const Center(child: Text('Product not found'));
    }

    // One scroll view only (you had two nested ones before)
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildImageSection(state),
          const SizedBox(height: 16),
          _buildInfoSection(product),
          if (state.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            _buildTagSection(state.tags),
          ],
          if (state.ingredients.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildIngredientSection(state.ingredients),
          ],
          const SizedBox(height: 24),
          _buildNoteSection(),
        ],
      ),
    );
  }

  Widget _buildImageSection(ProductDetailState state) {
    final images = (state.product?.images?.values ?? const <String?>[])
        .whereType<String>()
        .where((url) => url.isNotEmpty)
        .toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: ProductImageCarousel(imageUrls: images),
    );
  }

  Widget _buildInfoSection(ProductResponse product) {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.name, style: theme.textTheme.h3),
        const SizedBox(height: 4),
        Text(
          _formatPrice(product.unitPrice),
          style: theme.textTheme.large.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildTagSection(List<TagResponse> tags) {
    // Tags are short labels, so badges in a Wrap beat a vertical list
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final tag in tags) ShadBadge.secondary(child: Text(tag.name)),
      ],
    );
  }

  Widget _buildIngredientSection(List<IngredientDto> ingredients) {
    final theme = ShadTheme.of(context);

    return ShadCard(
      width: double.infinity,
      title: const Text('Ingredients'),
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final i in ingredients)
              ShadBadge.outline(
                child: Text(
                  i.name,
                  style: TextStyle(color: theme.colorScheme.foreground),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoteSection() {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Note for the kitchen', style: theme.textTheme.small),
        const SizedBox(height: 8),
        ShadTextarea(
          controller: noteController,
          placeholder: const Text('e.g. no onions, extra spicy'),
          minHeight: 80,
        ),
      ],
    );
  }

  // Widget _buildBody(ProductDetailState state) {
  //   if (state.status == ProductInfoLoadStatus.loading) {
  //     return const SizedBox.shrink();
  //   }

  //   if (state.errorMessage != null) {
  //     return Center(child: Text(state.errorMessage!));
  //   }

  //   final product = state.product;

  //   if (product == null) {
  //     return const Center(child: Text('Product not found'));
  //   }

  //   return SingleChildScrollView(
  //     padding: const EdgeInsets.all(16),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.stretch,
  //       children: [
  //         _buildImageSection(state),
  //         _buildInfoSection(product),
  //         _buildTagSection(state.tags),
  //         _buildIngredientSection(state.ingredients),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildImageSection(ProductDetailState state) {
  //   final images = (state.product?.images?.values ?? const <String?>[])
  //       .whereType<String>()
  //       .where((url) => url.isNotEmpty)
  //       .toList();

  //   return ProductImageCarousel(imageUrls: images);
  // }

  // Widget _buildInfoSection(ProductResponse product) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [Text(product.name), Text(product.unitPrice.toString())],
  //   );
  // }

  // Widget _buildTagSection(List<TagResponse> tags) {
  //   if (tags.isEmpty) {
  //     return const SizedBox.shrink();
  //   }
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Tags',
  //         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  //       ),
  //       const SizedBox(height: 8),
  //       ...tags.map(
  //         (tag) => Padding(
  //           padding: const EdgeInsets.symmetric(vertical: 4),
  //           child: Text(tag.name),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  // Widget _buildIngredientSection(List<IngredientDto> ingredients) {
  //   if (ingredients.isEmpty) {
  //     return const SizedBox.shrink();
  //   }

  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const Text(
  //         'Ingredients',
  //         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //       ),
  //       const SizedBox(height: 8),
  //       ...ingredients.map(
  //         (ingredient) => Padding(
  //           padding: const EdgeInsets.symmetric(vertical: 4),
  //           child: Text(ingredient.name),
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
