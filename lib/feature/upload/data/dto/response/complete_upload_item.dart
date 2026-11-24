import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/upload_status.dart';

part 'complete_upload_item.freezed.dart';
part 'complete_upload_item.g.dart';

@freezed
abstract class CompleteUploadItem with _$CompleteUploadItem {
  const factory CompleteUploadItem({
    required String uploadId,
    required UploadStatus status,
    required String message,
  }) = _CompleteUploadItem;

  factory CompleteUploadItem.fromJson(Map<String, dynamic> json) =>
      _$CompleteUploadItemFromJson(json);
}
