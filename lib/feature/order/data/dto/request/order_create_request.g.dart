// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderCreateRequest _$OrderCreateRequestFromJson(Map<String, dynamic> json) =>
    _OrderCreateRequest(
      previewRequest: OrderPreviewRequest.fromJson(
        json['previewRequest'] as Map<String, dynamic>,
      ),
      paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
      transactionRef: json['transactionRef'] as String?,
    );

Map<String, dynamic> _$OrderCreateRequestToJson(_OrderCreateRequest instance) =>
    <String, dynamic>{
      'previewRequest': instance.previewRequest,
      'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
      'transactionRef': instance.transactionRef,
    };

const _$PaymentMethodEnumMap = {
  PaymentMethod.VN_PAY: 'VN_PAY',
  PaymentMethod.COD: 'COD',
};
