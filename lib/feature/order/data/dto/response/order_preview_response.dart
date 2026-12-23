import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/cart_item_response_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_error_dto.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/preview_voucher_dto.dart';

import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'order_preview_response.freezed.dart';
part 'order_preview_response.g.dart';

@freezed
abstract class OrderPreviewResponse with _$OrderPreviewResponse {
  const factory OrderPreviewResponse({
    BranchInfoResponse? branchInfo,
    required List<CartItemResponseDto> items,
    @DecimalConverter() required Decimal subtotal,
    @DecimalConverter() Decimal? deliveryFee,
    @DecimalConverter() Decimal? total,
    PreviewVoucherDto? orderVoucher,
     PreviewVoucherDto? deliveryVoucher,
    List<PreviewErrorDto?>? errors,
    required bool readyToPlaceOrder,
     @DecimalConverter() Decimal? km,

  }) = _OrderPreviewResponse;

  factory OrderPreviewResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderPreviewResponseFromJson(json);
}
