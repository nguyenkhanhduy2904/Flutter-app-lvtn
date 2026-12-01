import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/create_product_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_option_item_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_option_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/product_size_request.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/upload/presentation/view_model/image_upload_view_model.dart';
import 'package:uuid/uuid.dart';

final productCreateViewModelProvider =
    NotifierProvider.autoDispose<ProductCreateViewModel, ProductCreateState>(
      ProductCreateViewModel.new,
    );

class ProductCreateViewModel extends Notifier<ProductCreateState> {
  final _uuid = Uuid();

  @override
  ProductCreateState build() {
    return ProductCreateState();
  }

  void next() {
    final i = state.step.index;
    if (i < ProductCreateStep.values.length - 1) {
      state = state.copyWith(step: ProductCreateStep.values[i + 1]);
    }
  }

  void back() {
    final i = state.step.index;
    if (i > 0) {
      state = state.copyWith(step: ProductCreateStep.values[i - 1]);
    }
  }

  void setBasic({
    String? name,
    String? desc,
    String? unitPrice,
    List<String>? tagIds,
  }) {
    state = state.copyWith(
      draft: state.draft.copyWith(
        name: name ?? state.draft.name,
        desc: desc ?? state.draft.desc,
        unitPrice: unitPrice ?? state.draft.unitPrice,
        tagIds: tagIds ?? state.draft.tagIds,
      ),
    );
  }
  //options

  void _setOptions(List<OptionDraft> options) {
    state = state.copyWith(draft: state.draft.copyWith(options: options));
  }

  void _editOption(String optionId, OptionDraft Function(OptionDraft) edit) {
    _setOptions([
      for (final o in state.draft.options) o.id == optionId ? edit(o) : o,
    ]);
  }

  void addOption() => _setOptions([
    ...state.draft.options,
    OptionDraft(
      id: _uuid.v4(),
      items: [OptionItemDraft(id: _uuid.v4())],
    ),
  ]);

  void removeOption(String id) => _setOptions(
    state.draft.options.where((remove) => remove.id != id).toList(),
  );

  void updateOption(String optionId, {String? name, bool? isRequired}) =>
      _editOption(
        optionId,
        (o) => o.copyWith(
          name: name ?? o.name,
          isRequired: isRequired ?? o.isRequired,
        ),
      );

  // ---- option items (nested one level) ----
  void addOptionItem(String optionId) => _editOption(
    optionId,
    (o) => o.copyWith(
      items: [
        ...o.items,
        OptionItemDraft(id: _uuid.v4()),
      ],
    ),
  );

  void removeOptionItem(String optionId, String itemId) => _editOption(
    optionId,
    (o) => o.copyWith(items: o.items.where((i) => i.id != itemId).toList()),
  );

  void updateOptionItem(String optionId, String itemId, String name) =>
      _editOption(
        optionId,
        (o) => o.copyWith(
          items: [
            for (final i in o.items)
              i.id == itemId ? i.copyWith(name: name) : i,
          ],
        ),
      );

  void _setSizes(List<SizeDraft> sizes) =>
      state = state.copyWith(draft: state.draft.copyWith(sizes: sizes));

  void _editSize(String sizeId, SizeDraft Function(SizeDraft) edit) {
    _setSizes([
      for (final s in state.draft.sizes) s.id == sizeId ? edit(s) : s,
    ]);
  }

  void addSize() => _setSizes([
    ...state.draft.sizes,
    SizeDraft(
      id: _uuid.v4(),
      ingredients: [SizeIngredientDraft(id: _uuid.v4())],
    ),
  ]);

  void removeSize(String sizeId) =>
      _setSizes(state.draft.sizes.where((s) => s.id != sizeId).toList());

  void updateSize(String sizeId, {String? name, String? additionalPrice}) =>
      _editSize(
        sizeId,
        (s) => s.copyWith(
          name: name ?? s.name,
          additionalPrice: additionalPrice ?? s.additionalPrice,
        ),
      );

  // ---- size ingredients ----
  void addSizeIngredient(String sizeId) => _editSize(
    sizeId,
    (s) => s.copyWith(
      ingredients: [
        ...s.ingredients,
        SizeIngredientDraft(id: _uuid.v4()),
      ],
    ),
  );

  void removeSizeIngredient(String sizeId, String rowId) => _editSize(
    sizeId,
    (s) => s.copyWith(
      ingredients: s.ingredients.where((i) => i.id != rowId).toList(),
    ),
  );

  void updateSizeIngredient(
    String sizeId,
    String rowId, {
    String? ingredientId,
    String? quantity,
  }) => _editSize(
    sizeId,
    (s) => s.copyWith(
      ingredients: [
        for (final i in s.ingredients)
          i.id == rowId
              ? i.copyWith(
                  ingredientId: ingredientId ?? i.ingredientId,
                  quantity: quantity ?? i.quantity,
                )
              : i,
      ],
    ),
  );

  //img
  void setImages(List<XFile> files) =>
      state = state.copyWith(draft: state.draft.copyWith(images: files));

  Future<void> submit() async {
    state = state.copyWith(
      submitStatus: ProductSubmitStatus.submitting,
      error: null,
    );
    try {
      final files = state.draft.images;
      final uploadIds = await ref
          .read(imageUploadViewModelProvider.notifier)
          .uploadAndConfirmImages(files);

      if (uploadIds == null) {
        state = state.copyWith(
          submitStatus: ProductSubmitStatus.failure,
          error: 'Image upload failed',
        );
        return;
      }

      final request = toRequest(state.draft, uploadIds);
      final response = await ref
          .read(productRepositoryProvider)
          .createProduct(request);
      state = state.copyWith(
        response: response.data,
        submitStatus: ProductSubmitStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        submitStatus: ProductSubmitStatus.failure,
        error: 'Could not create the product. Please try again.',
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  CreateProductRequest toRequest(ProductDraft draft, List<String> uploadIds) {
    return CreateProductRequest(
      uploadIds: {for (var i = 0; i < uploadIds.length; i++) i: uploadIds[i]},
      name: draft.name.trim(),
      desc: draft.desc.trim(),
      unitPrice: Decimal.parse(draft.unitPrice.trim()),
      tagIds: draft.tagIds.toSet(),
      options: [
        for (final o in draft.options)
          ProductOptionRequest(
            isRequired: o.isRequired,
            name: o.name.trim(),
            optionItems: [
              for (final i in o.items)
                ProductOptionItemRequest(name: i.name.trim()),
            ],
          ),
      ],
      sizes: [
        for (final u in draft.sizes)
          ProductSizeRequest(
            name: u.name.trim(),
            additionalPrice: Decimal.parse(u.additionalPrice.trim()),
            ingredients: [
              for (final y in u.ingredients)
                ProductIngredientRequest(
                  quantity: Decimal.parse(y.quantity.trim()),
                  ingredientId: y.ingredientId,
                ),
            ],
          ),
      ],
    );
  }

  Future<void> loadLookup() async {
    state = state.copyWith(
      formStatus: ProductFormLoadStatus.loading,
      error: null,
    );

    try {
      final tagRepo = ref.read(productRepositoryProvider);
      final ingredientRepo = ref.read(ingredientRepositoryProvider);

      final tagResponse = await tagRepo.getTagList(null, 0, 20);

      final ingredientReponse = await ingredientRepo.getIngredientList(
        null,
        0,
        20,
      );

      state = state.copyWith(
        tags: tagResponse.data?.content ?? [],
        ingredients: ingredientReponse.data?.content ?? [],
        formStatus: ProductFormLoadStatus.success,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        formStatus: ProductFormLoadStatus.failure,
        error: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void goTo(ProductCreateStep step) => state = state.copyWith(step: step);
}
