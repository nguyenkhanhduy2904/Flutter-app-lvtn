import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'image_upload_item.freezed.dart';

enum ImageUploadStatus {
  waiting,
  requestingUrl,
  uploading,
  confirming,
  uploaded,
  success,
  failure,
}

@freezed
abstract class ImageUploadItem with _$ImageUploadItem {
  const factory ImageUploadItem({
    required String localId,
    required XFile file,
    @Default(ImageUploadStatus.waiting) ImageUploadStatus status,
    String? uploadId,
    @Default(0.0) double progress,
    String? errorMessage,
  }) = _ImageUploadItem;
}
