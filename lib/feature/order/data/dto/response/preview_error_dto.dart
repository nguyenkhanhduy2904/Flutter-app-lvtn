import 'package:freezed_annotation/freezed_annotation.dart';

part 'preview_error_dto.freezed.dart';
part 'preview_error_dto.g.dart';

enum PreviewErrorCode {
    ADDRESS_REQUIRED,
    OUT_OF_DELIVERY_RANGE,
    BRANCH_NOT_FOUND,
    BRANCH_CLOSED,
    BRANCH_REQUIRED,
    PRODUCT_UNAVAILABLE,
    INVALID_SIZE,
    INVALID_OPTION,
    EMPTY_CART,
    INVALID_QUANTITY,
    SIZE_REQUIRED,
    OPTION_REQUIRED,
    DELIVERY_FEE_UNAVAILABLE,
    PHONE_REQUIRED,
    CANT_FIND_USER,
}

@freezed
abstract class PreviewErrorDto with _$PreviewErrorDto {
  const factory PreviewErrorDto({
    String? lineId,
    String? message,
    PreviewErrorCode? code,
  }) = _PreviewErrorDto;

  factory PreviewErrorDto.fromJson(Map<String, dynamic> json) =>
      _$PreviewErrorDtoFromJson(json);
}
