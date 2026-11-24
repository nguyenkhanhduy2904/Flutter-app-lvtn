import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'product_detail_state.freezed.dart';

@freezed
abstract class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState({
    @Default(ProductInfoLoadStatus.initial) ProductInfoLoadStatus status,
    String? errorMessage,
  }) = _ProductDetailState;
}
