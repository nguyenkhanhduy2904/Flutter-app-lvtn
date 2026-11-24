import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/presigned_upload_item.dart';

part 'presigned_upload_response.freezed.dart';
part 'presigned_upload_response.g.dart';

@freezed
abstract class PresignedUploadResponse with _$PresignedUploadResponse {
  const factory PresignedUploadResponse({
    required List<PresignedUploadItem> uploads,
  }) = _PresignedUploadResponse;

  factory PresignedUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$PresignedUploadResponseFromJson(json);
}
