// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_preview_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderPreviewResponse _$OrderPreviewResponseFromJson(
  Map<String, dynamic> json,
) => _OrderPreviewResponse(
  branchInfo: json['branchInfo'] == null
      ? null
      : BranchInfoResponse.fromJson(json['branchInfo'] as Map<String, dynamic>),
  items: (json['items'] as List<dynamic>)
      .map((e) => CartItemResponseDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  subtotal: const DecimalConverter().fromJson(json['subtotal'] as num),
  deliveryFee: _$JsonConverterFromJson<num, Decimal>(
    json['deliveryFee'],
    const DecimalConverter().fromJson,
  ),
  total: _$JsonConverterFromJson<num, Decimal>(
    json['total'],
    const DecimalConverter().fromJson,
  ),
  orderVoucher: json['orderVoucher'] == null
      ? null
      : PreviewVoucherDto.fromJson(
          json['orderVoucher'] as Map<String, dynamic>,
        ),
  deliveryVoucher: json['deliveryVoucher'] == null
      ? null
      : PreviewVoucherDto.fromJson(
          json['deliveryVoucher'] as Map<String, dynamic>,
        ),
  errors: (json['errors'] as List<dynamic>?)
      ?.map(
        (e) => e == null
            ? null
            : PreviewErrorDto.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  readyToPlaceOrder: json['readyToPlaceOrder'] as bool,
  km: _$JsonConverterFromJson<num, Decimal>(
    json['km'],
    const DecimalConverter().fromJson,
  ),
);

Map<String, dynamic> _$OrderPreviewResponseToJson(
  _OrderPreviewResponse instance,
) => <String, dynamic>{
  'branchInfo': instance.branchInfo,
  'items': instance.items,
  'subtotal': const DecimalConverter().toJson(instance.subtotal),
  'deliveryFee': _$JsonConverterToJson<num, Decimal>(
    instance.deliveryFee,
    const DecimalConverter().toJson,
  ),
  'total': _$JsonConverterToJson<num, Decimal>(
    instance.total,
    const DecimalConverter().toJson,
  ),
  'orderVoucher': instance.orderVoucher,
  'deliveryVoucher': instance.deliveryVoucher,
  'errors': instance.errors,
  'readyToPlaceOrder': instance.readyToPlaceOrder,
  'km': _$JsonConverterToJson<num, Decimal>(
    instance.km,
    const DecimalConverter().toJson,
  ),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
