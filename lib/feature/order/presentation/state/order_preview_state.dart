import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_preview_response.dart';

part 'order_preview_state.freezed.dart';


enum OrderPreviewLoadStatus { initial, loading, success, failure }

@freezed
abstract class OrderPreviewState with _$OrderPreviewState {
  const factory OrderPreviewState({
    @Default(OrderPreviewLoadStatus.initial) OrderPreviewLoadStatus loadStatus,
    OrderPreviewRequest? request,
    OrderPreviewResponse? response,
    String? error,
  }) = _OrderPreviewState;

  
}
