import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_create_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_preview_response.dart';

part 'order_preview_state.freezed.dart';


enum OrderPreviewLoadStatus { initial, loading, success, failure }
enum OrderSubmitStatus {idle, submitting, success, failure}

@freezed
abstract class OrderPreviewState with _$OrderPreviewState {
  const factory OrderPreviewState({
    @Default(OrderPreviewLoadStatus.initial) OrderPreviewLoadStatus loadStatus,
    @Default(OrderSubmitStatus.idle) OrderSubmitStatus submitStatus,
    String? submitError,
    OrderCreateResponse? submitResponse,
    @Default([]) List<BranchInfoResponse> branchInfos,
    @Default(BranchListLoadStatus.initial) branchListStatus,
    OrderPreviewRequest? request,
    OrderPreviewResponse? response,
    String? error,
  }) = _OrderPreviewState;

  
}
