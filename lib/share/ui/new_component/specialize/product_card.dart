import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Image-first product tile: no border, the image carries the card.
///
/// Its height is fixed by the width it is given (see [heightFor]) so it can
/// sit in a grid or a horizontal list without measuring its content.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    this.image,
    required this.name,
    required this.price,
    this.tags = const [],
    this.onPressed,
  });

  final ImageProvider? image;
  final String name;
  final Decimal price;

  /// Tag names; only the first two are shown, on one line.
  final List<String> tags;
  final VoidCallback? onPressed;

  static const double _imageAspectRatio = 4 / 3;
  static const double _radius = 12;

  // Below the image, at text scale 1: gap + name (2 lines) + gap + price +
  // gap + tag row.
  static const double _bodyHeight = 8 + 40 + 4 + 20 + 8 + 24;

  /// Height of a card [width] wide at the given text scale.
  static double heightFor(double width, TextScaler textScaler) =>
      width / _imageAspectRatio + textScaler.scale(_bodyHeight);

  Widget _buildImage(ShadThemeData theme) {
    final placeholder = ColoredBox(
      // a touch darker than muted so it stays visible on the tinted rails
      color: Color.alphaBlend(
        theme.colorScheme.border.withValues(alpha: 0.6),
        theme.colorScheme.muted,
      ),
      child: Center(
        child: Icon(
          LucideIcons.utensils,
          size: 28,
          color: theme.colorScheme.mutedForeground,
        ),
      ),
    );

    if (image == null) return placeholder;

    return Image(
      image: image!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, _, _) => placeholder,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final shownTags = tags.take(2).toList();

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(_radius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: _imageAspectRatio,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(_radius),
              child: _buildImage(theme),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.small.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.format(price),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.small,
                  ),
                  if (shownTags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (var i = 0; i < shownTags.length; i++) ...[
                          if (i > 0) const SizedBox(width: 4),
                          Flexible(
                            child: ShadBadge.secondary(
                              child: Text(
                                shownTags[i],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
