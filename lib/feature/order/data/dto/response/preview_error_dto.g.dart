// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preview_error_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PreviewErrorDto _$PreviewErrorDtoFromJson(Map<String, dynamic> json) =>
    _PreviewErrorDto(
      lineId: json['lineId'] as String?,
      message: json['message'] as String?,
      code: $enumDecodeNullable(_$PreviewErrorCodeEnumMap, json['code']),
    );

Map<String, dynamic> _$PreviewErrorDtoToJson(_PreviewErrorDto instance) =>
    <String, dynamic>{
      'lineId': instance.lineId,
      'message': instance.message,
      'code': _$PreviewErrorCodeEnumMap[instance.code],
    };

const _$PreviewErrorCodeEnumMap = {
  PreviewErrorCode.ADDRESS_REQUIRED: 'ADDRESS_REQUIRED',
  PreviewErrorCode.OUT_OF_DELIVERY_RANGE: 'OUT_OF_DELIVERY_RANGE',
  PreviewErrorCode.BRANCH_NOT_FOUND: 'BRANCH_NOT_FOUND',
  PreviewErrorCode.BRANCH_CLOSED: 'BRANCH_CLOSED',
  PreviewErrorCode.BRANCH_REQUIRED: 'BRANCH_REQUIRED',
  PreviewErrorCode.PRODUCT_UNAVAILABLE: 'PRODUCT_UNAVAILABLE',
  PreviewErrorCode.INVALID_SIZE: 'INVALID_SIZE',
  PreviewErrorCode.INVALID_OPTION: 'INVALID_OPTION',
  PreviewErrorCode.EMPTY_CART: 'EMPTY_CART',
  PreviewErrorCode.INVALID_QUANTITY: 'INVALID_QUANTITY',
  PreviewErrorCode.SIZE_REQUIRED: 'SIZE_REQUIRED',
  PreviewErrorCode.OPTION_REQUIRED: 'OPTION_REQUIRED',
  PreviewErrorCode.DELIVERY_FEE_UNAVAILABLE: 'DELIVERY_FEE_UNAVAILABLE',
  PreviewErrorCode.PHONE_REQUIRED: 'PHONE_REQUIRED',
  PreviewErrorCode.CANT_FIND_USER: 'CANT_FIND_USER',
};
