import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/image_upload_item.dart';

part 'image_upload_state.freezed.dart';

@freezed
abstract class ImageUploadState with _$ImageUploadState {
  const ImageUploadState._();

  const factory ImageUploadState({@Default([]) List<ImageUploadItem> images}) =
      _ImageUploadState;

  bool get isUploading => images.any(
    (image) =>
        image.status == ImageUploadStatus.requestingUrl ||
        image.status == ImageUploadStatus.uploading ||
        image.status == ImageUploadStatus.confirming,
  );

  bool get hasFailure =>
      images.any((image) => image.status == ImageUploadStatus.failure);

  bool get allUploaded =>
      images.isNotEmpty &&
      images.every((image) => image.status == ImageUploadStatus.success);

  bool get allCompleted =>
      images.isNotEmpty &&
      images.every(
        (image) =>
            image.status == ImageUploadStatus.success ||
            image.status == ImageUploadStatus.failure,
      );

  List<String> get uploadIds => images
      .where((image) => image.status == ImageUploadStatus.success)
      .map((image) => image.uploadId!)
      .toList();
}
