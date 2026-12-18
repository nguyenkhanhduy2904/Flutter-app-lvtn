import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/core/network/plain_dio_provider.dart';
import 'package:restaurant_app_fe/feature/order/data/api/order_api.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_create_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_preview_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';

import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return OrderRepository(OrderApi(ref.watch(interceptorDioProvider)));
});

class OrderRepository {
  OrderRepository(this._orderApi);

  final OrderApi _orderApi;

  Future<ApiResponse<OrderPreviewResponse>> previewOrder(
    OrderPreviewRequest request,
  ) {
    return _orderApi.previewOrder(request);
  }

  Future<ApiResponse<OrderCreateResponse>> createOrder(
    OrderCreateRequest request,
  ) {
    return _orderApi.createOrder(request);
  }

  Future<ApiResponse<PageResponse<OrderSummaryResponse>>> getOrders(
    String? status,
    int size,
    int page,
  ) {
    return _orderApi.getOrders(status, page, size);
  }

  Future<ApiResponse<OrderDetailResponse>> getMyOrderDetail({
    required String id,
  }) {
    return _orderApi.getMyOrderDetail(id);
  }

  Future<ApiResponse<OrderDetailResponse>> getStaffOrderDetail({
    required String id,
  }) {
    return _orderApi.getStaffOrderDetail(id);
  }

  Future<ApiResponse<OrderDetailResponse>> cancelOrder({required String id}) {
    return _orderApi.cancelOrder(id);
  }

  Future<ApiResponse<PageResponse<OrderSummaryResponse>>> getBranchOrders(
    List<String>? status,
    int size,
    int page,
    String id,
  ) {
    return _orderApi.getBranchOrders(status, id, page, size);
  }

  Future<ApiResponse<OrderDetailResponse>> changeOrderStatus({
    required String id,
    required OrderStatus orderStatus,
  }) {
    return _orderApi.changeOrderStatus(id, orderStatus.name);
  }
}
