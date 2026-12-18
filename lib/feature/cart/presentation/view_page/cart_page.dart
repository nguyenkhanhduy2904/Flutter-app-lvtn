import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_model/cart_view_model.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/cart_item_request_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/product_cart_item.dart';
import 'package:go_router/go_router.dart';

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
      appBar: AppAppBar(title: "Your cart", leading: AppBackButton()),
      bottomNavigationBar: _buildBottomNav(),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon(
                  //   LucideIcons.shoppingCart,
                  //   size: 48,
                  //   color: theme.colorScheme.mutedForeground,
                  // ),
                  const SizedBox(height: 12),
                  Text('Your cart is empty'),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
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

  Widget _buildBottomNav() {
    final items = ref.watch(cartViewModelProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: items.isEmpty ? null : _goToPreview,
            child: const Text("Proceed to checkout"),
          ),
        ),
      ),
    );
  }

  void _goToPreview() {
    final items = ref.read(cartViewModelProvider);

    // Convert cart items into OrderPreviewRequest here

    OrderPreviewRequest request = OrderPreviewRequest(
      userOrderVoucherId: null,
      userDeliveryVoucherId: null,
      items: [
        for (final item in items)
          CartItemRequestDto(
            lineId: item.lineKey,
            productId: item.productId,
            quantity: item.quantity,
            sizeId: item.sizeId ?? "",
            optionItemIds: [for (final id in item.ls) id.itemId],
          ),
      ],
    );

    context.push('/order_preview', extra: request);
  }
}
