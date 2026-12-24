import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppImagePicker extends StatelessWidget {
  const AppImagePicker({
    super.key,
    required this.images,
    required this.onChanged,
    this.existingUrls = const [],
    this.onRemoveExisting,
    this.maxItems = 6,
    this.columns = 4,
    this.spacing = 8,
    this.heroAspectRatio = 16 / 9,
  });

  final List<XFile> images;
  final ValueChanged<List<XFile>> onChanged;

  /// Images already on the server, shown before [images].
  final List<String> existingUrls;
  final ValueChanged<int>? onRemoveExisting;
  final int maxItems;
  final int columns;
  final double spacing;
  final double heroAspectRatio;

  Future<void> _pick(BuildContext context) async {
    final remaining = maxItems - existingUrls.length - images.length;
    if (remaining <= 0) return;

    final picker = ImagePicker();
    // pickMultiImage requires limit >= 2, so use pickImage for the last slot
    final List<XFile> picked = remaining == 1
        ? [
            await picker.pickImage(source: ImageSource.gallery),
          ].whereType<XFile>().toList()
        : await picker.pickMultiImage(limit: remaining);

    final existing = images.map((f) => f.path).toSet();
    final candidates = picked.where((f) => !existing.contains(f.path)).toList();
    final fresh = candidates.take(remaining).toList();
    if (fresh.isNotEmpty) onChanged([...images, ...fresh]);

    // some galleries ignore the limit, so say what was left out
    final skipped = candidates.length - fresh.length;
    if (skipped > 0 && context.mounted) {
      AppToast.error(
        context,
        title: context.l10n.image_limit_skipped(maxItems, skipped),
      );
    }
  }

  /// [index] counts over the existing images first, then the picked ones.
  void _remove(int index) {
    if (index < existingUrls.length) {
      onRemoveExisting?.call(index);
    } else {
      onChanged([...images]..removeAt(index - existingUrls.length));
    }
  }

  Widget _image(int index) {
    if (index < existingUrls.length) {
      return CachedNetworkImage(
        imageUrl: existingUrls[index],
        fit: BoxFit.cover,
        errorWidget: (_, _, _) => const Icon(LucideIcons.imageOff),
      );
    }
    final file = images[index - existingUrls.length];
    return Image.file(File(file.path), fit: BoxFit.cover, cacheWidth: 800);
  }

  Key _key(int index) => ValueKey(
    index < existingUrls.length
        ? existingUrls[index]
        : images[index - existingUrls.length].path,
  );

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final tileSize = (width - spacing * (columns - 1)) / columns;

        final count = existingUrls.length + images.length;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (count == 0)
              _EmptyHero(
                height: width / heroAspectRatio,
                onTap: () => _pick(context),
              )
            else
              _ImageTile(
                key: _key(0),
                image: _image(0),
                width: width,
                height: width / heroAspectRatio,
                badge: context.l10n.create_thumbnail,
                onTap: () => _remove(0),
              ),
            if (count > 1) ...[
              SizedBox(height: spacing),
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (var i = 1; i < count; i++)
                    _ImageTile(
                      key: _key(i),
                      image: _image(i),
                      width: tileSize,
                      height: tileSize,
                      onTap: () => _remove(i),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            Center(
              child: ShadButton.outline(
                enabled: count < maxItems,
                onPressed: () => _pick(context),
                leading: const Icon(LucideIcons.imagePlus, size: 16),
                child: Text(context.l10n.addImage('$count', '$maxItems')),
              ),
            ),
            if (count > 0) ...[
              const SizedBox(height: 8),
              Text(
                context.l10n.tapAnImageTo,
                textAlign: TextAlign.center,
                style: theme.textTheme.muted,
              ),
            ],
          ],
        );
      },
    );
  }
}

class _EmptyHero extends StatelessWidget {
  const _EmptyHero({required this.height, required this.onTap});
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: theme.radius,
      child: Ink(
        height: height,
        decoration: BoxDecoration(
          color: theme.colorScheme.muted,
          borderRadius: theme.radius,
          border: Border.all(color: theme.colorScheme.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.image,
              size: 32,
              color: theme.colorScheme.mutedForeground,
            ),
            const SizedBox(height: 8),
            Text(context.l10n.tapToChooseImages, style: theme.textTheme.muted),
          ],
        ),
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  const _ImageTile({
    super.key,
    required this.image,
    required this.width,
    required this.height,
    required this.onTap,
    this.badge,
  });

  final Widget image;
  final double width;
  final double height;
  final String? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: theme.radius,
          border: Border.all(color: theme.colorScheme.border),
        ),
        child: ClipRRect(
          borderRadius: theme.radius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              image,
              if (badge != null)
                Positioned(
                  left: 8,
                  bottom: 8,
                  child: ShadBadge.secondary(child: Text(badge!)),
                ),
              // visual hint only; the whole tile is tappable
              Positioned(
                top: 6,
                right: 6,
                child: IgnorePointer(
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.x,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
