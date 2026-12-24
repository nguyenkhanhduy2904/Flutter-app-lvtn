import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_image_response.dart';
part 'draft.freezed.dart';

@freezed
abstract class ProductDraft with _$ProductDraft {
  const factory ProductDraft({
    @Default('') String name,
    @Default('') String desc,
    @Default('') String unitPrice, // text, parsed at the end
    @Default({}) Map<String, String> tags, // id to name, only ids are sent
    @Default([]) List<XFile> images, // picked on this device
    // edit only: images the product already has, and whether it is on sale
    @Default([]) List<ProductImageResponse> existingImages,
    @Default(ProductStatus.ACTIVE) ProductStatus status,
    @Default([]) List<OptionDraft> options,
    @Default([]) List<SizeDraft> sizes,
  }) = _ProductDraft;
}

@freezed
abstract class OptionDraft with _$OptionDraft {
  const factory OptionDraft({
    required String id, // UI id, never sent to the API
    @Default('') String name,
    @Default(false) bool isRequired,
    @Default([]) List<OptionItemDraft> items,
  }) = _OptionDraft;
}

@freezed
abstract class OptionItemDraft with _$OptionItemDraft {
  const factory OptionItemDraft({
    required String id, // UI id, never sent to the API
    @Default('') String name,
  }) = _OptionItemDraft;
}

@freezed
abstract class SizeDraft with _$SizeDraft {
  const factory SizeDraft({
    required String id,
    @Default('') String name,
    @Default('0') String additionalPrice,
    @Default([]) List<SizeIngredientDraft> ingredients,
  }) = _SizeDraft;
}

@freezed
abstract class SizeIngredientDraft with _$SizeIngredientDraft {
  const factory SizeIngredientDraft({
    required String id,
    @Default('') String ingredientId, // '' = not chosen yet
    @Default('') String ingredientName, // for display, not sent
    @Default('') String unit, // for display, not sent
    @Default('') String quantity, // text, parsed at the end
  }) = _SizeIngredientDraft;
}

@freezed
abstract class ImageDraft with _$ImageDraft {
  const factory ImageDraft({
    required String id,
    required XFile file,
    String? uploadId, // null until uploaded at submit
  }) = _ImageDraft;
}
