import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_image_picker.dart';

class ImagesStep extends ConsumerWidget {
  const ImagesStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch: the picker is stateless, so it must be re-fed on every change
    final images = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.images),
    );
    // empty while creating
    final existing = ref.watch(
      productCreateViewModelProvider.select((s) => s.draft.existingImages),
    );
    final vm = ref.read(productCreateViewModelProvider.notifier);

    return AppImagePicker(
      images: images,
      onChanged: vm.setImages,
      existingUrls: [for (final i in existing) i.imageUrl],
      onRemoveExisting: (i) => vm.removeExistingImage(existing[i].id),
      maxItems: 6,
    );
  }
}
