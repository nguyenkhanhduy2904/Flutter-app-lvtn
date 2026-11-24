import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.name,
    required this.price,
    this.description,
    this.imageUrl,
    this.onPressed,
    this.trailing,
  });

  final String name;
  final String? description;
  final String? imageUrl;
  final String price;
  final VoidCallback? onPressed;
  final Widget? trailing;

  static const double _imageSize = 56;

  Widget _buildImage() {
    final Widget content = (imageUrl == null || imageUrl!.isEmpty)
        ? _buildPlaceholder()
        : Image.network(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _buildPlaceholder(),
          );

    return SizedBox(
      width: _imageSize,
      height: _imageSize,
      child: ClipRRect(borderRadius: BorderRadius.circular(8), child: content),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.grey.shade800,
      child: const Center(
        child: Icon(Icons.fastfood_outlined, size: 24, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final hasDescription = description != null && description!.isNotEmpty;

    return ShadItem.outline(
      link: onPressed != null,
      onPressed: onPressed,
      media: ShadItemMedia(child: _buildImage()),
      title: Text(
        name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
      ),
      description: hasDescription
          ? Text(
              description!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.muted,
            )
          : null,
      actions: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(price, style: theme.textTheme.muted),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}
