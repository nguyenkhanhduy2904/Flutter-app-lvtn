import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/voucher/data/api/voucher_api.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/claim_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/request/create_voucher_request.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/claim_voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/create_voucher_response.dart';
import 'package:restaurant_app_fe/feature/voucher/data/dto/response/voucher_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:restaurant_app_fe/share/page_response.dart';

final voucherRepositoryProvider = Provider<VoucherRepository>((ref) {
  return VoucherRepository(VoucherApi(ref.watch(interceptorDioProvider)));
});

class VoucherRepository {
  VoucherRepository(this._voucherApi);

  final VoucherApi _voucherApi;

  Future<ApiResponse<CreateVoucherResponse>> createVoucher(
    CreateVoucherRequest request,
  ) {
    return _voucherApi.createVoucher(request);
  }

  Future<ApiResponse<ClaimVoucherResponse>> claimVoucher(
    ClaimVoucherRequest request,
  ) {
    return _voucherApi.claimVoucher(request);
  }

  // Sends the new status of one voucher to the server.
  Future<ApiResponse<VoucherResponse>> updateStatus(
    String voucherId,
    String status,
  ) {
    return _voucherApi.updateStatus(voucherId, {'status': status});
  }

  Future<ApiResponse<PageResponse<VoucherResponse>>> getMyVouchers(
    String? status,
    int page,
    int size,
  ) {
    return _voucherApi.getMyVouchers(status, page, size);
  }

  Future<ApiResponse<PageResponse<VoucherResponse>>> getVouchers(
    String? status,
    int page,
    int size,
  ) {
    return _voucherApi.getVouchers(status, page, size);
  }
}
