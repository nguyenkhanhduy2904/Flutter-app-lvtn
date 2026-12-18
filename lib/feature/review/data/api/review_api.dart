import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/create_review_request.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/create_review_response.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/retrofit.dart';

part 'review_api.g.dart';

@RestApi()
abstract class ReviewApi {
  factory ReviewApi(Dio dio, {String baseUrl}) = _ReviewApi;

  @POST("/review")
  Future<ApiResponse<CreateReviewResponse>> postReview(
    @Body() CreateReviewRequest request,
  );

  @GET("/review/{productId}")
  Future<ApiResponse<PageResponse<OrderItemReviewResponse>>>
  getReviewsByProductId(
    @Path("productId") String productId,
    @Query("page") int page,
    @Query("size") int size,
  );
}
