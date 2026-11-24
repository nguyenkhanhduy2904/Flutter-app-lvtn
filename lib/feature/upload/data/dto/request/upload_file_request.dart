import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_file_request.freezed.dart';
part 'upload_file_request.g.dart';

@freezed
abstract class UploadFileRequest with _$UploadFileRequest {
  const factory UploadFileRequest({
    required String clientId,
    required String fileName,

    required String contentType,

    required int fileSize,
  }) = _UploadFileRequest;

  factory UploadFileRequest.fromJson(Map<String, dynamic> json) =>
      _$UploadFileRequestFromJson(json);
}
