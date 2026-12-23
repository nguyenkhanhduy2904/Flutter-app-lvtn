import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/cart/data/entity/cart_item.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_detail_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_option_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_size_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_detail_view_model.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view/view_review_widget.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_separator.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_cart_item.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_image_carousel.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const _maxIngredientNames = 5;

final _currency = NumberFormat.currency(
  locale: 'vi_VN',
  symbol: '₫',
  decimalDigits: 0,
);

String _formatPrice(Decimal value) => _currency.format(value.toDouble());

class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  final _noteController = TextEditingController();

  /// Kept outside setState so changing it rebuilds only the bottom bar.
  final _quantity = TextEditingController(text: '1');

  String? _sizeId;

  final Map<String, String> _optionChoices = {}; // optionId - optionItemId

  /// Used to scroll to a required option the user has not picked.
  final Map<String, GlobalKey> _optionKeys = {};

  bool _tryToAdd = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  @override
  void dispose() {
    _noteController.dispose();
    _quantity.dispose();
    super.dispose();
  }

  void _load() {
    ref
        .read(productDetailViewModelProvider.notifier)
        .getProductDetail(id: widget.productId);
  }

  /// The user's pick, otherwise the size with the lowest additional price.
  ProductSizeResponse? _selectedSize(ProductDetailResponse product) {
    if (product.sizes.isEmpty) return null;
    for (final size in product.sizes) {
      if (size.id == _sizeId) return size;
    }
    return product.sizes.reduce(
      (a, b) => a.additionPrice <= b.additionPrice ? a : b,
    );
  }

  GlobalKey _optionKey(String optionId) =>
      _optionKeys.putIfAbsent(optionId, GlobalKey.new);

  void _selectOption(String optionId, String? itemId) {
    setState(() {
      if (itemId == null) {
        _optionChoices.remove(optionId);
      } else {
        _optionChoices[optionId] = itemId;
      }
    });
  }

  void _addToCart(ProductDetailResponse product) {
    final missing = [
      for (final option in product.options)
        if (option.isRequired && !_optionChoices.containsKey(option.id)) option,
    ];
    if (missing.isNotEmpty) {
      setState(() => _tryToAdd = true);
      final target = _optionKeys[missing.first.id]?.currentContext;
      if (target != null) {
        Scrollable.ensureVisible(
          target,
          alignment: 0.1,
          duration: const Duration(milliseconds: 300),
        );
      }
      return;
    }

    final quantity = int.tryParse(_quantity.text) ?? 0;
    if (quantity < 1 || quantity > maxItemQuantity) return;

    final added = ref
        .read(cartViewModelProvider.notifier)
        .add(_buildCartItem(product, quantity));

    if (added) {
      AppToast.success(
        context,
        title: context.l10n.product_add_to_your_cart(product.name, quantity),
      );
      context.pop();
    } else {
      AppToast.error(context, title: context.l10n.product_pls_login_first);
    }
  }

  CartItem _buildCartItem(ProductDetailResponse product, int quantity) {
    final note = _noteController.text.trim();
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
      quantity: quantity,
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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productDetailViewModelProvider);
    final status = state.status;

    // The provider outlives this page, so it can still hold another product.
    final product =
        status == ProductInfoLoadStatus.success &&
            state.product?.id == widget.productId
        ? state.product
        : null;

    final Widget body;
    if (product != null) {
      body = _buildContent(product);
    } else if (status == ProductInfoLoadStatus.failure) {
      body = _LoadFailed(onRetry: _load);
    } else if (status == ProductInfoLoadStatus.success &&
        state.product == null) {
      body = Center(child: Text(context.l10n.product_not_found));
    } else {
      body = const SizedBox.expand();
    }

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.product_detail,
        leading: const AppBackButton(),
      ),
      body: AppLoadingOverlay(
        isLoading: status == ProductInfoLoadStatus.loading,
        child: body,
      ),
      bottomNavigationBar: product == null
          ? null
          : _BottomBar(
              quantity: _quantity,
              unitPrice:
                  product.unitPrice +
                  (_selectedSize(product)?.additionPrice ?? Decimal.zero),
              onAdd: () => _addToCart(product),
            ),
    );
  }

  Widget _buildContent(ProductDetailResponse product) {
    final size = _selectedSize(product);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ProductImageCarousel(
              imageUrls: product.images
                  .map((image) => image.imageUrl)
                  .whereType<String>()
                  .where((url) => url.isNotEmpty)
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          _Header(product: product),
          if (size != null) ...[
            const SizedBox(height: 16),
            _SizeSelector(
              sizes: product.sizes,
              selected: size,
              onChanged: (id) => setState(() => _sizeId = id),
            ),
          ],
          for (final option in product.options) ...[
            const SizedBox(height: 16),
            _OptionSelector(
              key: _optionKey(option.id),
              option: option,
              value: _optionChoices[option.id],
              showError:
                  _tryToAdd &&
                  option.isRequired &&
                  !_optionChoices.containsKey(option.id),
              onChanged: (itemId) => _selectOption(option.id, itemId),
            ),
          ],
          const SizedBox(height: 24),
          _NoteField(controller: _noteController),
          const SizedBox(height: 24),
          _ReviewSection(productId: widget.productId),
        ],
      ),
    );
  }
}

/// A boxed block of its own, so its paging reads as part of the reviews.
class _ReviewSection extends StatelessWidget {
  const _ReviewSection({required this.productId});

  final String productId;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ShadCard(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      backgroundColor: theme.colorScheme.card,
      title: Row(
        spacing: 8,
        children: [
          Icon(
            LucideIcons.messageSquare,
            size: 20,
            color: theme.colorScheme.primary,
          ),
          Text(context.l10n.product_review, style: theme.textTheme.h4),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          const AppSeparator(
            direction: SeparatorDirection.horizontal,
            margin: EdgeInsets.zero,
          ),
          ViewReviewWidget(productId: productId),
        ],
      ),
    );
  }
}

class _LoadFailed extends StatelessWidget {
  const _LoadFailed({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Text(
              context.l10n.somethingWentWrong,
              textAlign: TextAlign.center,
              style: ShadTheme.of(context).textTheme.muted,
            ),
            AppButton(
              variant: AppButtonVariant.outline,
              onPressed: onRetry,
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

/// Name, price, description and tags.
class _Header extends StatelessWidget {
  const _Header({required this.product});

  final ProductDetailResponse product;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final description = product.description?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(child: Text(product.name, style: theme.textTheme.h3)),
            Text(
              _formatPrice(product.unitPrice),
              style: theme.textTheme.h4.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        if (description.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(description, style: theme.textTheme.muted),
        ],
        if (product.tags.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in product.tags)
                ShadBadge.secondary(child: Text(tag.name)),
            ],
          ),
        ],
        const SizedBox(height: 16),
        const ShadSeparator.horizontal(margin: EdgeInsets.zero),
      ],
    );
  }
}

class _SizeSelector extends StatelessWidget {
  const _SizeSelector({
    required this.sizes,
    required this.selected,
    required this.onChanged,
  });

  final List<ProductSizeResponse> sizes;
  final ProductSizeResponse selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.product_size, style: theme.textTheme.small),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) => ShadSelect<String>(
            minWidth: constraints.maxWidth,
            maxWidth: constraints.maxWidth,
            initialValue: selected.id,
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
            selectedOptionBuilder: (context, value) => Text(
              sizes.firstWhere((s) => s.id == value).name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
        _IngredientLine(size: selected),
      ],
    );
  }
}

/// Short "Contains: ..." note for the selected size.
class _IngredientLine extends StatelessWidget {
  const _IngredientLine({required this.size});

  final ProductSizeResponse size;

  @override
  Widget build(BuildContext context) {
    final names = [for (final i in size.ingredients) i.ingredient.name];
    if (names.isEmpty) return const SizedBox.shrink();

    final hidden = names.length - _maxIngredientNames;
    final text = [
      ...names.take(_maxIngredientNames),
      if (hidden > 0) context.l10n.product_more_ingredients(hidden),
    ].join(', ');

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        context.l10n.product_contains(text),
        style: ShadTheme.of(context).textTheme.muted,
      ),
    );
  }
}

class _OptionSelector extends StatelessWidget {
  const _OptionSelector({
    super.key,
    required this.option,
    required this.value,
    required this.showError,
    required this.onChanged,
  });

  final ProductOptionResponse option;
  final String? value;
  final bool showError;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: option.name,
            children: [
              if (option.isRequired)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: theme.colorScheme.destructive),
                ),
            ],
          ),
          style: theme.textTheme.small,
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) => ShadSelect<String>(
            minWidth: constraints.maxWidth,
            maxWidth: constraints.maxWidth,
            // lets the user clear an optional option
            allowDeselection: !option.isRequired,
            initialValue: value,
            placeholder: Text(
              option.isRequired
                  ? context.l10n.product_choose_one
                  : context.l10n.product_none,
            ),
            options: [
              for (final item in option.items)
                ShadOption(value: item.id, child: Text(item.name)),
            ],
            selectedOptionBuilder: (context, id) => Text(
              option.items.firstWhere((i) => i.id == id).name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onChanged: onChanged,
          ),
        ),
        if (showError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              context.l10n.product_pls_choose_one,
              style: theme.textTheme.small.copyWith(
                color: theme.colorScheme.destructive,
              ),
            ),
          ),
      ],
    );
  }
}

class _NoteField extends StatelessWidget {
  const _NoteField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.product_note_for_kitchen,
          style: ShadTheme.of(context).textTheme.small,
        ),
        const SizedBox(height: 8),
        ShadTextarea(
          controller: controller,
          placeholder: Text(context.l10n.product_no_onion_placeholder),
          minHeight: 80,
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.quantity,
    required this.unitPrice,
    required this.onAdd,
  });

  /// The typed quantity, as text.
  final TextEditingController quantity;

  /// Product price plus the selected size's additional price.
  final Decimal unitPrice;
  final VoidCallback onAdd;

  void _step(int count, int delta) {
    quantity.text = '${(count + delta).clamp(1, maxItemQuantity)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Scaffold does not lift this bar above the keyboard by itself.
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.background,
            border: Border(top: BorderSide(color: theme.colorScheme.border)),
          ),
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: quantity,
            builder: (context, value, _) {
              final count = int.tryParse(value.text) ?? 0;
              final valid = count >= 1 && count <= maxItemQuantity;

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!valid) ...[
                    Text(
                      context.l10n.product_quantity_range(maxItemQuantity),
                      style: theme.textTheme.small.copyWith(
                        color: theme.colorScheme.destructive,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      ShadIconButton.outline(
                        icon: const Icon(LucideIcons.minus),
                        enabled: count > 1,
                        onPressed: () => _step(count, -1),
                      ),
                      const SizedBox(width: 4),
                      SizedBox(
                        width: 56,
                        child: ShadInput(
                          controller: quantity,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      ShadIconButton.outline(
                        icon: const Icon(LucideIcons.plus),
                        enabled: count < maxItemQuantity,
                        onPressed: () => _step(count, 1),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ShadButton(
                          onPressed: valid ? onAdd : null,
                          enabled: valid,
                          child: Text(
                            context.l10n.product_add_to_cart(
                              valid
                                  ? _formatPrice(
                                      unitPrice * Decimal.fromInt(count),
                                    )
                                  : '—',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
