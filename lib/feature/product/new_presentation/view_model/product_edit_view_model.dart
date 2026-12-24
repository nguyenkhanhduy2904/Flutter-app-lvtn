import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_product_section_requests.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_detail_response.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_create_view_model.dart';
import 'package:restaurant_app_fe/feature/upload/presentation/view_model/image_upload_view_model.dart';

/// Edits one section of an existing product.
///
/// It stands in for [ProductCreateViewModel] (see `ProductEditPage`), so the
/// create step widgets work unchanged.
class ProductEditViewModel extends ProductCreateViewModel {
  ProductEditViewModel(this.productId, this.section);

  final String productId;
  final ProductCreateStep section;

  @override
  ProductCreateState build() =>
      const ProductCreateState(loadStatus: ProductInfoLoadStatus.loading);

  Future<void> load() async {
    state = state.copyWith(loadStatus: ProductInfoLoadStatus.loading);
    try {
      final response = await ref
          .read(productRepositoryProvider)
          .getProductDetail(productId);
      if (!ref.mounted) return;

      final draft = _toDraft(response.data!);
      state = state.copyWith(
        draft: draft,
        original: draft,
        loadStatus: ProductInfoLoadStatus.success,
      );
    } catch (error, stackTrace) {
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!ref.mounted) return;
      state = state.copyWith(loadStatus: ProductInfoLoadStatus.failure);
    }
  }

  void setStatus(ProductStatus status) =>
      state = state.copyWith(draft: state.draft.copyWith(status: status));

  /// Saves this screen's section only.
  @override
  Future<void> submit() async {
    if (state.submitStatus == ProductSubmitStatus.submitting) return;

    state = state.copyWith(submitStatus: ProductSubmitStatus.submitting);
    try {
      await _save(state.draft);
      if (!ref.mounted) return;
      state = state.copyWith(submitStatus: ProductSubmitStatus.success);
    } catch (error, stackTrace) {
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!ref.mounted) return;
      state = state.copyWith(submitStatus: ProductSubmitStatus.failure);
    }
  }

  Future<void> _save(ProductDraft draft) async {
    final repo = ref.read(productRepositoryProvider);

    switch (section) {
      case ProductCreateStep.basics:
        final request = toRequest(draft.copyWith(sizes: []), []);
        await repo.updateProductMetaData(
          productId,
          UpdateProductMetaRequest(
            name: request.name,
            description: request.desc ?? '',
            unitPrice: request.unitPrice,
            tagIds: request.tagIds.toList(),
            status: draft.status,
          ),
        );

      case ProductCreateStep.images:
        final uploaded = await ref
            .read(imageUploadViewModelProvider.notifier)
            .uploadAndConfirmImages(draft.images);
        if (uploaded == null) throw Exception('Image upload failed');

        final ids = [for (final i in draft.existingImages) i.id, ...uploaded];
        await repo.updateProductImages(
          productId,
          UpdateProductImagesRequest(
            uploadIds: {for (var i = 0; i < ids.length; i++) i: ids[i]},
          ),
        );

      case ProductCreateStep.options:
        await repo.updateProductOptions(
          productId,
          UpdateProductOptionsRequest(
            options: toRequest(draft.copyWith(sizes: []), []).options,
          ),
        );

      case ProductCreateStep.sizes:
        await repo.updateProductSizes(
          productId,
          UpdateProductSizesRequest(sizes: toRequest(draft, []).sizes),
        );

      case ProductCreateStep.review:
        throw StateError('Review is not an editable section');
    }
  }

  ProductDraft _toDraft(ProductDetailResponse product) => ProductDraft(
    name: product.name,
    desc: product.description ?? '',
    unitPrice: product.unitPrice.toString(),
    status: product.status,
    tags: {for (final t in product.tags) t.id: t.name},
    existingImages: [...product.images]
      ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder)),
    options: [
      for (final o in product.options)
        OptionDraft(
          id: o.id,
          name: o.name,
          isRequired: o.isRequired,
          items: [
            for (final i in o.items) OptionItemDraft(id: i.id, name: i.name),
          ],
        ),
    ],
    sizes: [
      for (final s in product.sizes)
        SizeDraft(
          id: s.id,
          name: s.name,
          additionalPrice: s.additionPrice.toString(),
          ingredients: [
            for (final row in s.ingredients)
              SizeIngredientDraft(
                id: row.id,
                ingredientId: row.ingredient.id,
                ingredientName: row.ingredient.name,
                unit: row.ingredient.unit,
                // 2.0 is shown as "2"
                quantity: Decimal.parse('${row.quantity}').toString(),
              ),
          ],
        ),
    ],
  );
}
