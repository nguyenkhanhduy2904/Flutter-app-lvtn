import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/upload_file_request.dart';

part 'presigned_upload_request.freezed.dart';
part 'presigned_upload_request.g.dart';

@freezed
abstract class PresignedUploadRequest with _$PresignedUploadRequest {
  const factory PresignedUploadRequest({
    required List<UploadFileRequest> files,
  }) = _PresignedUploadRequest;

  factory PresignedUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$PresignedUploadRequestFromJson(json);
}
