import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/cart/data/entity/cart_item.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/cart_item_request_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_cart_item.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});
  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  @override
  Widget build(BuildContext context) {
    final items = ref.watch(cartViewModelProvider);
    final vm = ref.read(cartViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(title: context.l10n.yourCart, leading: AppBackButton()),
      bottomNavigationBar: items.isEmpty
          ? null
          : _CheckoutBar(items: items, onCheckout: _goToPreview),
      body: items.isEmpty
          ? const _EmptyCart()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final item = items[i];
                return ProductCartItem(
                  cartItem: item,
                  onIncrement: () => vm.setQuantity(i, item.quantity + 1),
                  onDecrement: () => vm.setQuantity(i, item.quantity - 1),
                  onRemove: () => vm.remove(i),
                  onNoteChanged: (note) => vm.updateNote(i, note),
                );
              },
            ),
    );
  }

  void _goToPreview() {
    final items = ref.read(cartViewModelProvider);
    final user = ref.read(authViewModelProvider).userInfo; // UserInfoResponse?

    // default address, if the user has one
    final defaultAddress = user?.addresses
        .where((a) => a.isDefault)
        .firstOrNull;

    final phone = user?.phone?.trim();
    final contactName = user?.displayName.trim();

    final lng = defaultAddress?.longitude.toDouble();
    final lat = defaultAddress?.latitude.toDouble();

    // only send address if we have coordinates too, since delivery
    // fee/distance can't be computed from text alone
    final hasUsableAddress =
        defaultAddress != null && lng != null && lat != null;

    final request = OrderPreviewRequest(
      address: hasUsableAddress ? defaultAddress.address : null,
      longitude: hasUsableAddress ? lng : null,
      latitude: hasUsableAddress ? lat : null,
      phone: (phone == null || phone.isEmpty) ? null : phone,
      contactName: (contactName == null || contactName.isEmpty)
          ? null
          : contactName,
      userOrderVoucherId: null,
      userDeliveryVoucherId: null,
      items: [
        for (final item in items)
          CartItemRequestDto(
            lineId: item.lineKey,
            productId: item.productId,
            quantity: item.quantity,
            note: item.note,
            sizeId: item.sizeId ?? "",
            optionItemIds: [for (final id in item.ls) id.itemId],
          ),
      ],
    );

    context.push('/order_preview', extra: request);
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(
              LucideIcons.shoppingCart,
              size: 48,
              color: theme.colorScheme.mutedForeground,
            ),
            Text(
              context.l10n.yourCartIsEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.muted,
            ),
            AppButton(
              variant: AppButtonVariant.outline,
              onPressed: () => context.go('/customer-home'),
              child: Text(context.l10n.cartBrowseMenu),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar({required this.items, required this.onCheckout});

  final List<CartItem> items;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final subtotal = items.fold(
      Decimal.zero,
      (sum, item) =>
          sum +
          (Decimal.parse(item.unitPrice) + item.additionPrice) *
              Decimal.fromInt(item.quantity),
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Text(
                    context.l10n.od_subtotal,
                    style: theme.textTheme.large,
                  ),
                ),
                Text(
                  CurrencyFormatter.format(subtotal),
                  style: theme.textTheme.large,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(context.l10n.cartSubtotalHint, style: theme.textTheme.muted),
            const SizedBox(height: 12),
            AppButton(
              variant: AppButtonVariant.primary,
              onPressed: onCheckout,
              child: Text(context.l10n.proceedToCheckout),
            ),
          ],
        ),
      ),
    );
  }
}
