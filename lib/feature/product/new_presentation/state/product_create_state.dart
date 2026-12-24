import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/create_product_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/draft/draft.dart';

part 'product_create_state.freezed.dart';

enum ProductCreateStep { basics, images, options, sizes, review }

/// The images could not be uploaded, so the product was not sent.
class ImageUploadFailed {
  const ImageUploadFailed();
}

@freezed
abstract class ProductCreateState with _$ProductCreateState {
  const factory ProductCreateState({
    @Default(ProductCreateStep.basics) ProductCreateStep step,

    Object? error,
    @Default(ProductSubmitStatus.idle) ProductSubmitStatus submitStatus,
    @Default(ProductDraft()) ProductDraft draft,

    CreateProductResponse? response,

    // edit only
    @Default(ProductInfoLoadStatus.initial) ProductInfoLoadStatus loadStatus,
    ProductDraft? original, // as loaded, to tell whether anything changed
  }) = _ProductCreateState;
}
