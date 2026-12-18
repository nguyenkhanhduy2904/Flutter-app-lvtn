import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_create_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_detail_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_preview_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_summary_response.dart';
import 'package:restaurant_app_fe/feature/order/data/order_enum.dart';

import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/retrofit.dart';
part 'order_api.g.dart';

@RestApi()
abstract class OrderApi {
  factory OrderApi(Dio dio, {String baseUrl}) = _OrderApi;

  @POST("/order2/preview")
  Future<ApiResponse<OrderPreviewResponse>> previewOrder(
    @Body() OrderPreviewRequest request,
  );

  @POST("/order2/create-order")
  Future<ApiResponse<OrderCreateResponse>> createOrder(
    @Body() OrderCreateRequest request,
  );

  @GET("/order2/orders")
  Future<ApiResponse<PageResponse<OrderSummaryResponse>>> getOrders(
    @Query("status") String? status,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/order2/orders/branch/{id}")
  Future<ApiResponse<PageResponse<OrderSummaryResponse>>> getBranchOrders(
    @Query("statuses") List<String>? status,
    @Path("id") String id,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/order2/{id}")
  Future<ApiResponse<OrderDetailResponse>> getMyOrderDetail(
    @Path("id") String id,
  );

  @GET("/order2/staff/{id}")
  Future<ApiResponse<OrderDetailResponse>> getStaffOrderDetail(
    @Path("id") String id,
  );

  @PATCH("/order2/{id}/status/{status}")
  Future<ApiResponse<OrderDetailResponse>> changeOrderStatus(
    @Path("id") String id,
    @Path("status") String status
  );



  @GET("/order2/{id}/cancel")
  Future<ApiResponse<OrderDetailResponse>> cancelOrder(@Path("id") String id);
}
