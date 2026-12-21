import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:restaurant_app_fe/share/converter/currency_formatter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    this.image,
    required this.name,
    required this.price,
    this.tag,
    this.onPressed,
  });

  final ImageProvider? image;
  final String name;
  final Decimal price;
  final List<Widget>? tag;
  final VoidCallback? onPressed;

  Widget _buildImage() {
    if (image == null) {
      return const Center(child: Icon(Icons.fastfood, size: 40));
    }

    return Image(
      image: image!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return const Center(child: Icon(Icons.fastfood, size: 40));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: ShadCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(aspectRatio: 4 / 3, child: _buildImage()),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.large.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyFormatter.format(price),
                    style: theme.textTheme.small.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (tag != null && tag!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: tag!.take(2).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
