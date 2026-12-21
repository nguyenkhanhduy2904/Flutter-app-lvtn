import 'dart:math';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/cart/data/entity/cart_item.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_detail_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_image_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_size_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_detail_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view/view_review_widget.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_image_carousel.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({super.key, required this.productId});
  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
  final String productId;
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  String _formatPrice(Decimal value) => _currency.format(value.toDouble());
  final noteController = TextEditingController();
  final _currency = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );
  int _quantity = 1;

  String? _sizeId;

  final Map<String, String> _optionChoices = {}; //optionId - optionItemId

  bool _tryToAdd = false;

  ProductSizeResponse? _selectedSize(ProductDetailResponse product) {
    if (product.sizes.isEmpty) return null;
    // the user's pick, if there is one
    for (final s in product.sizes) {
      if (s.id == _sizeId) return s;
    }

    // otherwise default to the size with the lowest additional price
    return product.sizes.reduce(
      (a, b) => a.additionPrice <= b.additionPrice ? a : b,
    );
  }

  Decimal _unitPriceWithSize(ProductDetailResponse p) =>
      p.unitPrice + (_selectedSize(p)?.additionPrice ?? Decimal.zero);

  List<String> _missingRequired(ProductDetailResponse p) => [
    for (final o in p.options)
      if (o.isRequired && !_optionChoices.containsKey(o.id)) o.name,
  ];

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
    final product = state.product;

    return Scaffold(
      appBar: AppAppBar(title: l10n.product_detail, leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.status == ProductInfoLoadStatus.loading,
        child: _buildBody(state),
      ),
      bottomNavigationBar:
          (state.status == ProductInfoLoadStatus.loading || product == null)
          ? null
          : _buildBottomBar(product),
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
      return Center(child: Text(l10n.product_not_found));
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
          const SizedBox(height: 16),
          _buildTagSection(state.product!.tags),
          const SizedBox(height: 16),
          _buildOptionSection(product),
          const SizedBox(height: 16),
          _buildSizeSection(product),

          const SizedBox(height: 24),
          _buildNoteSection(),
          const SizedBox(height: 24),
          _buildReviewSection(state),
        ],
      ),
    );
  }

  Widget _buildImageSection(ProductDetailState state) {
    final images = (state.product?.images ?? const <ProductImageResponse>[])
        .map((image) => image.imageUrl)
        .whereType<String>()
        .where((url) => url.isNotEmpty)
        .toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: ProductImageCarousel(imageUrls: images),
    );
  }

  Widget _buildInfoSection(ProductDetailResponse product) {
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

  Widget _buildNoteSection() {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.product_note_for_kitchen, style: theme.textTheme.small),
        const SizedBox(height: 8),
        ShadTextarea(
          controller: noteController,
          placeholder: Text(l10n.product_no_onion_placeholder),
          minHeight: 80,
        ),
      ],
    );
  }

  Widget _buildBottomBar(ProductDetailResponse product) {
    final theme = ShadTheme.of(context);
    // final total = product.unitPrice * Decimal.fromInt(_quantity);
    final total = _unitPriceWithSize(product) * Decimal.fromInt(_quantity);

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.background,
          border: Border(top: BorderSide(color: theme.colorScheme.border)),
        ),
        child: Row(
          children: [
            ShadIconButton.outline(
              icon: const Icon(LucideIcons.minus),
              onPressed: _quantity > 1
                  ? () => setState(() => _quantity--)
                  : null,
            ),
            SizedBox(
              width: 40,
              child: Text(
                '$_quantity',
                textAlign: TextAlign.center,
                style: theme.textTheme.large,
              ),
            ),
            ShadIconButton.outline(
              icon: const Icon(LucideIcons.plus),
              onPressed: () => setState(() => _quantity++),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ShadButton(
                onPressed: () {
                  final missing = _missingRequired(product);
                  if (missing.isNotEmpty) {
                    setState(() => _tryToAdd = true);
                    AppToast.error(
                      context,
                      title: l10n.product_please_choose({missing.join(', ')}),
                    );
                    return;
                  }

                  final ok = ref
                      .read(cartViewModelProvider.notifier)
                      .add(buildCartItem(product));

                  if (ok) {
                    AppToast.success(
                      context,
                      title: l10n.product_add_to_your_cart(
                        product.name,
                        _quantity,
                      ),
                    );
                    context.pop();
                  } else {
                    AppToast.error(
                      context,
                      title: l10n.product_pls_login_first,
                    );
                  }
                },
                child: Text(l10n.product_add_to_cart(_formatPrice(total))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeSection(ProductDetailResponse product) {
    final sizes = product.sizes;
    if (sizes.isEmpty) return const SizedBox.shrink();
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.product_size, style: theme.textTheme.h4),
        const SizedBox(height: 8),
        ShadSelect<String>(
          initialValue: _selectedSize(product)!.id,
          placeholder: Text(context.l10n.product_select_size),
          options: [
            for (final s in sizes)
              ShadOption(
                value: s.id,
                child: Text(
                  s.additionPrice == Decimal.zero
                      ? s.name
                      : '${s.name}  (+ ${_formatPrice(s.additionPrice)})',
                ),
              ),
          ],
          selectedOptionBuilder: (context, value) =>
              Text(sizes.firstWhere((s) => s.id == value).name),
          onChanged: (v) {
            if (v != null) setState(() => _sizeId = v);
          },
        ),
      ],
    );
  }

  Widget _buildOptionSection(ProductDetailResponse product) {
    if (product.options.isEmpty) return const SizedBox.shrink();
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final option in product.options) ...[
          Row(
            children: [
              Text(option.name, style: theme.textTheme.small),
              if (option.isRequired)
                Text(
                  ' *',
                  style: TextStyle(color: theme.colorScheme.destructive),
                ),
            ],
          ),
          const SizedBox(height: 6),
          ShadSelect<String>(
            // lets the user clear an optional option
            allowDeselection: !option.isRequired,
            initialValue: _optionChoices[option.id],
            placeholder: Text(
              option.isRequired ? l10n.product_choose_one : l10n.product_none,
            ),
            options: [
              for (final item in option.items)
                ShadOption(value: item.id, child: Text(item.name)),
            ],
            selectedOptionBuilder: (context, value) =>
                Text(option.items.firstWhere((i) => i.id == value).name),
            onChanged: (v) => setState(() {
              if (v == null) {
                _optionChoices.remove(option.id);
              } else {
                _optionChoices[option.id] = v;
              }
            }),
          ),
          if (_tryToAdd &&
              option.isRequired &&
              !_optionChoices.containsKey(option.id))
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l10n.product_pls_choose_one,
                style: TextStyle(
                  color: theme.colorScheme.destructive,
                  fontSize: 12,
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }

  // Widget _buildSizeRow(ProductSizeResponse size) {
  //   final theme = ShadTheme.of(context);
  //   final isBase = size.additionPrice == Decimal.zero;

  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         children: [
  //           Expanded(
  //             child: Text(
  //               size.name,
  //               style: theme.textTheme.p.copyWith(fontWeight: FontWeight.w600),
  //             ),
  //           ),
  //           Text(
  //             isBase ? 'Base price' : '+ ${_formatPrice(size.additionPrice)}',
  //             style: isBase
  //                 ? theme.textTheme.muted
  //                 : theme.textTheme.small.copyWith(
  //                     color: theme.colorScheme.primary,
  //                     fontWeight: FontWeight.w600,
  //                   ),
  //           ),
  //         ],
  //       ),
  //       if (size.ingredients.isNotEmpty) ...[
  //         const SizedBox(height: 4),
  //         Text(
  //           size.ingredients
  //               .map((i) => '${i.ingredient.name} ${i.quantity}')
  //               .join(' · '),
  //           style: theme.textTheme.muted,
  //         ),
  //       ],
  //     ],
  //   );
  // }

  Widget _buildReviewSection(ProductDetailState state) {
    final ready =
        state.status == ProductInfoLoadStatus.success && state.product != null;

    return ready
        ? AppSection(
            title: l10n.product_review,
            child: ViewReviewWidget(productId: widget.productId),
          )
        : const SizedBox.shrink();
  }

  CartItem buildCartItem(ProductDetailResponse product) {
    final note = noteController.text.trim();
    final size = _selectedSize(product);
    final imageUrl = product.images
        .map((i) => i.imageUrl)
        .whereType<String>()
        .where((u) => u.isNotEmpty)
        .firstOrNull;
    return CartItem(
      productId: widget.productId,
      name: product.name,
      unitPrice: product.unitPrice.toString(),
      imageUrl: imageUrl,
      quantity: _quantity,
      note: note.isEmpty ? null : note,
      sizeId: size?.id,
      sizeName: size?.name,
      additionPrice: size?.additionPrice ?? Decimal.zero,
      ls: [
        for (final o in product.options)
          if (_optionChoices.containsKey(o.id))
            OptionChoices(
              optionId: o.id,
              optionName: o.name,
              itemId: _optionChoices[o.id]!,
              itemName: o.items
                  .firstWhere((i) => i.id == _optionChoices[o.id])
                  .name,
            ),
      ],
    );
  }
}
