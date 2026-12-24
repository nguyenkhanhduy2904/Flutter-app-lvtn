import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/product/data/api/product_api.dart';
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

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository(ProductApi(ref.watch(interceptorDioProvider)));
});

class ProductRepository {
  ProductRepository(this._productApi);

  final ProductApi _productApi;

  Future<ApiResponse<TagResponse>> createTag({required String name}) {
    return _productApi.createTag(CreateTagRequest(name: name));
  }

  Future<ApiResponse<CreateProductResponse>> createProduct(
    CreateProductRequest request,
  ) {
    return _productApi.createProduct(request);
  }

  Future<ApiResponse<PageResponse<TagResponse>>> getTagList(
    String? name,
    int page,
    int size,
  ) {
    return _productApi.getAllTags(name, page, size);
  }

  Future<ApiResponse<List<TagResponse>>> getTags(TagListRequest request) {
    return _productApi.getTagList(request);
  }

  Future<ApiResponse<TagResponse>> updateTag(
    String id,
    UpdateTagRequest request,
  ) {
    return _productApi.updateTag(id, request);
  }

  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getProductList(
    String? name,
    List<String>? tagIds,
    bool matchAllTags,
    int page,
    int size,
  ) {
    return _productApi.getProductList(name, tagIds, matchAllTags, page, size);
  }

  Future<ApiResponse<ProductResponse>> updateProduct(
    String id,
    UpdateProductRequest request,
  ) {
    return _productApi.updateProduct(id, request);
  }

  Future<ApiResponse<ProductDetailResponse>> updateProductMetaData(
    String id,
    UpdateProductMetaRequest request,
  ) {
    return _productApi.updateProductMetaData(id, request);
  }

  Future<ApiResponse<ProductDetailResponse>> updateProductImages(
    String id,
    UpdateProductImagesRequest request,
  ) {
    return _productApi.updateProductImages(id, request);
  }

  Future<ApiResponse<ProductDetailResponse>> updateProductOptions(
    String id,
    UpdateProductOptionsRequest request,
  ) {
    return _productApi.updateProductOptions(id, request);
  }

  Future<ApiResponse<ProductDetailResponse>> updateProductSizes(
    String id,
    UpdateProductSizesRequest request,
  ) {
    return _productApi.updateProductSizes(id, request);
  }

  Future<ApiResponse<ProductDetailResponse>> getProductDetail(String id) {
    return _productApi.getProductDetail(id);
  }

  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getBestSeller(
    String from,
    String to,
    int page,
    int size,
  ) {
    return _productApi.getBestSeller(from, to, page, size);
  }

  Future<ApiResponse<PageResponse<ProductSummaryResponse>>> getNewArrivals(
    int fromLastDays,
    int page,
    int size,
  ) {
    return _productApi.getNewArrivals(fromLastDays, page, size);
  }
}
