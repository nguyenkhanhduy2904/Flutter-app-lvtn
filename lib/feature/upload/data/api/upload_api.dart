import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/complete_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/presigned_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/complete_upload_response.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/presigned_upload_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:retrofit/retrofit.dart';
part 'upload_api.g.dart';

@RestApi()
abstract class UploadApi {
  factory UploadApi(Dio dio, {String baseUrl}) = _UploadApi;

  @POST("/uploads/product")
  Future<ApiResponse<PresignedUploadResponse>> requestProductUpload(
    @Body() PresignedUploadRequest request,
  );
  @POST("/uploads/avatar")
  Future<ApiResponse<PresignedUploadResponse>> requestAvatarUpload(
    @Body() PresignedUploadRequest request,
  );

  @POST("/uploads/complete")
  Future<ApiResponse<CompleteUploadResponse>> confirmUpload(
    @Body() CompleteUploadRequest request,
  );
}
