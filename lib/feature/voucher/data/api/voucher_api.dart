import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/claim_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/create_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/claim_voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/create_voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';
import 'package:retrofit/retrofit.dart';

part 'voucher_api.g.dart';

@RestApi()
abstract class VoucherApi {
  factory VoucherApi(Dio dio, {String baseUrl}) = _VoucherApi;

  @POST("/voucher2/create")
  Future<ApiResponse<CreateVoucherResponse>> createVoucher(
    @Body() CreateVoucherRequest request,
  );

  @POST("/voucher2/claim")
  Future<ApiResponse<ClaimVoucherResponse>> claimVoucher(
    @Body() ClaimVoucherRequest request,
  );

  // Switches a voucher on or off. The body is {"status": "ACTIVE" or "INACTIVE"}.
  @PATCH("/voucher2/{voucherId}/status")
  Future<ApiResponse<VoucherResponse>> updateStatus(
    @Path("voucherId") String voucherId,
    @Body() Map<String, dynamic> body,
  );

  @GET("/voucher2/my-vouchers")
  Future<ApiResponse<PageResponse<VoucherResponse>>> getMyVouchers(
    @Query("status") String? status,
    @Query("page") int page,
    @Query("size") int size,
  );

  @GET("/voucher2/vouchers")
  Future<ApiResponse<PageResponse<VoucherResponse>>> getVouchers(
    @Query("status") String? status,
    @Query("page") int page,
    @Query("size") int size,
  );
}
