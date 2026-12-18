import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/core/network/plain_dio_provider.dart';
import 'package:restaurant_app_fe/feature/review/data/api/review_api.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/create_review_request.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/create_review_response.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/order_item_review_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';

final reviewRepositoryProvider = Provider<ReviewRepository>((ref) {
  return ReviewRepository(
    publicApi: ReviewApi(ref.watch(plainDioProvider)),
    authApi: ReviewApi(ref.watch(interceptorDioProvider)),
  );
});

class ReviewRepository {
  ReviewRepository({required ReviewApi publicApi, required ReviewApi authApi})
    : _publicReviewApi = publicApi,
      _authReviewApi = authApi;

  final ReviewApi _publicReviewApi;
  final ReviewApi _authReviewApi;

  Future<ApiResponse<PageResponse<OrderItemReviewResponse>>>
  getReviewByProductId(String productId, int page, int size) {
    return _publicReviewApi.getReviewsByProductId(productId, page, size);
  }

  Future<ApiResponse<CreateReviewResponse>> postReview(
    CreateReviewRequest request,
  ) {
    return _authReviewApi.postReview(request);
  }
}
