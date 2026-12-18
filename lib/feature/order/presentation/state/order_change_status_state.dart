import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';

part 'order_change_status_state.freezed.dart';

enum OrderChangeStatusStatus {idle, submitting, failure, success}

@freezed
abstract class OrderChangeStatusState with _$OrderChangeStatusState {
  const factory OrderChangeStatusState({
    @Default(OrderChangeStatusStatus.idle) OrderChangeStatusStatus statusStatus,
    String? errorMessage,
    OrderDetailResponse? orderResponse
    
  }) = _OrderChangeStatusState;

  
}