import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/create_product_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/create_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/tag_list_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_product_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_product_section_requests.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/create_product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_detail_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'product_api.g.dart';

@RestApi()
abstract class ProductApi {
  factory ProductApi(Dio dio, {String baseUrl}) = _ProductApi;

  @POST("/product/create-tag")
  Future<ApiResponse<TagResponse>> createTag(@Body() CreateTagRequest request);

  //
  @POST("/product/create-product")
  Future<ApiResponse<CreateProductResponse>> createProduct(
    @Body() CreateProductRequest request,
  );

  //

  @GET("/product/tag")
  Future<ApiResponse<PageResponse<TagResponse>>> getAllTags(
    @Query("name") String? name,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/product/tag/list")
  Future<ApiResponse<List<TagResponse>>> getTagList(
    @Body() TagListRequest request,
  );

  @GET("/product")
  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getProductList(
    @Query("name") String? name,
    @Query("tagIds") List<String>? tagIds,
    @Query("matchAllTags") bool matchAllTags,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/product/{id}")
  Future<ApiResponse<ProductDetailResponse>> getProductDetail(
    @Path("id") String id,
  );

  @PATCH("/product/tag/{id}")
  Future<ApiResponse<TagResponse>> updateTag(
    @Path("id") String id,
    @Body() UpdateTagRequest request,
  );

  @PUT("/product/product/{id}/meta-data")
  Future<ApiResponse<ProductDetailResponse>> updateProductMetaData(
    @Path("id") String id,
    @Body() UpdateProductMetaRequest request,
  );

  @PUT("/product/product/{id}/images")
  Future<ApiResponse<ProductDetailResponse>> updateProductImages(
    @Path("id") String id,
    @Body() UpdateProductImagesRequest request,
  );

  @PUT("/product/product/{id}/options")
  Future<ApiResponse<ProductDetailResponse>> updateProductOptions(
    @Path("id") String id,
    @Body() UpdateProductOptionsRequest request,
  );

  @PUT("/product/product/{id}/sizes")
  Future<ApiResponse<ProductDetailResponse>> updateProductSizes(
    @Path("id") String id,
    @Body() UpdateProductSizesRequest request,
  );

  @PATCH("/product/{id}")
  Future<ApiResponse<ProductResponse>> updateProduct(
    @Path("id") String id,
    @Body() UpdateProductRequest request,
  );

  @GET("/product/best-seller")
  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getBestSeller(
    @Query("from") String from,
    @Query("to") String to,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/product/new-arrival")
  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getNewArrivals(
    @Query("fromLastDays") int fromLastDays,
    @Query("page") int page,
    @Query("size") int size,
  );
}
