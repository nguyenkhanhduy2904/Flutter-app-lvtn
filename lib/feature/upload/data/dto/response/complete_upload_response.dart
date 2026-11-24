import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/complete_upload_item.dart';

part 'complete_upload_response.freezed.dart';
part 'complete_upload_response.g.dart';

@freezed
abstract class CompleteUploadResponse with _$CompleteUploadResponse {
  const factory CompleteUploadResponse({
    required List<CompleteUploadItem> uploads,
  }) = _CompleteUploadResponse;

  factory CompleteUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$CompleteUploadResponseFromJson(json);
}
