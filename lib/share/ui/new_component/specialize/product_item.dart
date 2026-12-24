import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
    this.statusIcon,
    this.priceWidth,
  });

  final String name;
  final String? description;
  final String? imageUrl;
  final String price;
  final VoidCallback? onPressed;
  final Widget? trailing;

  /// Shown right after the name, e.g. an on/off marker.
  final Widget? statusIcon;

  /// Fixes the price column, so rows line up under a header.
  final double? priceWidth;

  static const double _imageSize = 56;

  Widget _buildImage(ShadColorScheme colors) {
    final placeholder = ColoredBox(
      color: colors.muted,
      child: Center(
        child: Icon(
          Icons.fastfood_outlined,
          size: 24,
          color: colors.mutedForeground,
        ),
      ),
    );
    final Widget content = (imageUrl == null || imageUrl!.isEmpty)
        ? placeholder
        : CachedNetworkImage(
            imageUrl: imageUrl!,
            fit: BoxFit.cover,
            placeholder: (_, _) => ColoredBox(color: colors.muted),
            errorWidget: (_, _, _) => placeholder,
          );

    return SizedBox(
      width: _imageSize,
      height: _imageSize,
      child: ClipRRect(borderRadius: BorderRadius.circular(8), child: content),
    );
  }

  Widget _buildTitle(ShadThemeData theme) {
    final title = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.small.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        if (statusIcon != null) ...[const SizedBox(width: 4), statusIcon!],
      ],
    );
    // under a header the price and trailing must stay on this line, so a long
    // name is cut short instead of pushing them to the next one
    return priceWidth == null ? title : _NoMinWidth(child: title);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final hasDescription = description != null && description!.isNotEmpty;

    return ShadItem.outline(
      link: onPressed != null,
      onPressed: onPressed,
      // tighter spacing leaves the name more room next to fixed columns
      gap: priceWidth == null ? null : 10,
      media: ShadItemMedia(child: _buildImage(theme.colorScheme)),
      title: _buildTitle(theme),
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
          if (priceWidth == null)
            Text(price, style: theme.textTheme.muted)
          else
            SizedBox(
              width: priceWidth,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(price, style: theme.textTheme.muted),
              ),
            ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

/// Reports no minimum width, so [ShadItem] squeezes the child rather than
/// wrapping its actions onto a second line.
class _NoMinWidth extends SingleChildRenderObjectWidget {
  const _NoMinWidth({required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderNoMinWidth();
}

class _RenderNoMinWidth extends RenderProxyBox {
  @override
  double computeMinIntrinsicWidth(double height) => 0;
}
