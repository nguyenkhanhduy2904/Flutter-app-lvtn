import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_create_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_create_response.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order_preview_response.dart';

import 'package:restaurant_app_fe/share/api_response.dart';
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

  

}
