import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'order_create_request.freezed.dart';
part 'order_create_request.g.dart';

enum PaymentMethod { VN_PAY, COD }

@freezed
abstract class OrderCreateRequest with _$OrderCreateRequest {
  const factory OrderCreateRequest({
    required OrderPreviewRequest previewRequest,
    required PaymentMethod paymentMethod,
    String? transactionRef,
  }) = _OrderCreateRequest;

  factory OrderCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$OrderCreateRequestFromJson(json);
}
