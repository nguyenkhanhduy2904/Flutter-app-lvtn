import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/core/network/plain_dio_provider.dart';
import 'package:restaurant_app_fe/feature/upload/data/api/upload_api.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/complete_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/presigned_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/complete_upload_response.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/presigned_upload_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';

final storageDioProvider = Provider<Dio>((ref) {
  return Dio();
});

final uploadRepositoryProvider = Provider<UploadRepository>((ref) {
  return UploadRepository(
    UploadApi(ref.watch(interceptorDioProvider)),
    ref.watch(storageDioProvider),
  );
});

class UploadRepository {
  const UploadRepository(this._uploadApi, this._plainDio);

  final UploadApi _uploadApi;
  final Dio _plainDio;

  Future<ApiResponse<PresignedUploadResponse>> requestProductUpload(
    PresignedUploadRequest request,
  ) {
    return _uploadApi.requestProductUpload(request);
  }

   Future<ApiResponse<PresignedUploadResponse>> requestAvatarUpload(
    PresignedUploadRequest request,
  ) {
    return _uploadApi.requestProductUpload(request);
  }

  Future<ApiResponse<CompleteUploadResponse>> confirmUpload(
    CompleteUploadRequest request,
  ) {
    return _uploadApi.confirmUpload(request);
  }

  Future<void> uploadToR2({
    required String uploadUrl,
    required XFile file,
    required String contentType,
    required void Function(double progress) onProgress,
  }) async {
    final bytes = await file.readAsBytes();

    await _plainDio.put(
      uploadUrl,
      data: bytes,
      options: Options(headers: {Headers.contentTypeHeader: contentType}),
      onSendProgress: (sent, total) {
        if (total > 0) {
          onProgress(sent / total);
        }
      },
    );
  }
}
