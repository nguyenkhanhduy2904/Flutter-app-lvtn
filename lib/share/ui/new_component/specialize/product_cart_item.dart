import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:restaurant_app_fe/feature/cart/data/entity/cart_item.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

/// Most of one item a customer can pick.
const maxItemQuantity = 99;

class ProductCartItem extends StatelessWidget {
  const ProductCartItem({
    super.key,
    required this.cartItem,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
    required this.onNoteChanged,
  });

  final CartItem cartItem;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;
  final ValueChanged<String?> onNoteChanged;

  static const double _imageSize = 72;
  static final _currency = NumberFormat.currency(
    locale: 'vi_VN',
    symbol: '₫',
    decimalDigits: 0,
  );

  String _format(Decimal v) => _currency.format(v.toDouble());

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final unitPrice = Decimal.parse(cartItem.unitPrice);
    final lineTotal =
        (unitPrice + cartItem.additionPrice) *
        Decimal.fromInt(cartItem.quantity);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImage(context),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + remove
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        cartItem.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.p.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    _smallButton(
                      icon: LucideIcons.trash2,
                      onPressed: onRemove,
                      ghost: true,
                    ),
                  ],
                ),
                Text(_format(unitPrice), style: theme.textTheme.muted),
                _buildSelections(context),
                const SizedBox(height: 8),

                // Note (tap to edit)
                _buildNote(context),
                const SizedBox(height: 10),

                // Stepper + line total
                Row(
                  children: [
                    _smallButton(
                      icon: LucideIcons.minus,
                      onPressed: cartItem.quantity > 1 ? onDecrement : null,
                    ),
                    SizedBox(
                      width: 32,
                      child: Text(
                        '${cartItem.quantity}',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.small,
                      ),
                    ),
                    _smallButton(
                      icon: LucideIcons.plus,
                      onPressed: cartItem.quantity < maxItemQuantity
                          ? onIncrement
                          : null,
                    ),
                    const Spacer(),
                    Text(
                      _format(lineTotal),
                      style: theme.textTheme.small.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelections(BuildContext context) {
    final theme = ShadTheme.of(context);
    final sizeName = cartItem.sizeName;
    final additionPrice = cartItem.additionPrice;
    final hasSize = sizeName != null && sizeName.isNotEmpty;

    if (!hasSize && cartItem.ls.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          if (hasSize)
            ShadBadge.secondary(
              child: Text(
                additionPrice > Decimal.zero
                    ? '$sizeName + ${_format(additionPrice)}'
                    : sizeName,
              ),
            ),
          for (final c in cartItem.ls)
            ShadBadge.outline(
              child: Text(
                '${c.optionName}: ${c.itemName}',
                style: theme.textTheme.small.copyWith(
                  color: theme.colorScheme.foreground,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _smallButton({
    required IconData icon,
    required VoidCallback? onPressed,
    bool ghost = false,
  }) {
    final iconWidget = Icon(icon, size: 14);
    return SizedBox(
      width: 28,
      height: 28,
      child: ghost
          ? ShadIconButton.ghost(
              padding: EdgeInsets.zero,
              enabled: onPressed != null,
              icon: iconWidget,
              onPressed: onPressed,
            )
          : ShadIconButton.outline(
              padding: EdgeInsets.zero,
              enabled: onPressed != null,
              icon: iconWidget,
              onPressed: onPressed,
            ),
    );
  }

  Widget _buildNote(BuildContext context) {
    final theme = ShadTheme.of(context);
    final hasNote = cartItem.note != null && cartItem.note!.isNotEmpty;

    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: () => _editNote(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Icon(
              LucideIcons.pencil,
              size: 12,
              color: theme.colorScheme.mutedForeground,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                hasNote ? cartItem.note! : context.l10n.cartAddNote,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.muted.copyWith(
                  fontStyle: hasNote ? FontStyle.normal : FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editNote(BuildContext context) async {
    final controller = TextEditingController(text: cartItem.note);

    final result = await showShadDialog<String>(
      context: context,
      builder: (dialogContext) => ShadDialog(
        title: Text(context.l10n.product_note_for_kitchen),
        actions: [
          ShadButton.outline(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.cancel),
          ),
          ShadButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: Text(context.l10n.save),
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: ShadTextarea(
            controller: controller,
            placeholder: Text(context.l10n.eGNoOnions),
            minHeight: 80,
          ),
        ),
      ),
    );

    controller.dispose();

    if (result == null) return; // cancelled
    final trimmed = result.trim();
    onNoteChanged(trimmed.isEmpty ? null : trimmed);
  }

  Widget _buildImage(BuildContext context) {
    final url = cartItem.imageUrl;
    final Widget content = (url == null || url.isEmpty)
        ? _buildPlaceholder(context)
        : Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _buildPlaceholder(context),
          );

    return SizedBox(
      width: _imageSize,
      height: _imageSize,
      child: ClipRRect(borderRadius: BorderRadius.circular(8), child: content),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Container(
      color: theme.colorScheme.muted,
      child: Center(
        child: Icon(
          Icons.fastfood_outlined,
          size: 24,
          color: theme.colorScheme.mutedForeground,
        ),
      ),
    );
  }
}
