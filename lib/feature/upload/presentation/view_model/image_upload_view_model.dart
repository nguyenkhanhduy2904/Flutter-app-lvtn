import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/image_upload_item.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/complete_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/presigned_upload_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/request/upload_file_request.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/response/presigned_upload_item.dart';
import 'package:restaurant_app_fe/feature/upload/data/dto/upload_status.dart';
import 'package:restaurant_app_fe/feature/upload/data/repo/upload_repository.dart';
import 'package:restaurant_app_fe/feature/upload/presentation/state/image_upload_state.dart';
import 'package:mime/mime.dart';
import 'package:uuid/uuid.dart';

enum UploadPurpose { product, avatar }

final imageUploadViewModelProvider =
    NotifierProvider<ImageUploadViewModel, ImageUploadState>(
      ImageUploadViewModel.new,
    );

class ImageUploadViewModel extends Notifier<ImageUploadState> {
  @override
  ImageUploadState build() {
    return ImageUploadState();
  }

  UploadRepository get _repo => ref.read(uploadRepositoryProvider);

  void addImages(List<XFile> files) {
    final newImages = files
        .map((file) => ImageUploadItem(localId: const Uuid().v4(), file: file))
        .toList();

    state = state.copyWith(images: [...state.images, ...newImages]);
  }

  void removeImage(String localId) {
    state = state.copyWith(
      images: state.images.where((image) => image.localId != localId).toList(),
    );
  }

  void reorderImages(int oldIndex, int newIndex) {
    final images = [...state.images];

    if (oldIndex < 0 ||
        oldIndex >= images.length ||
        newIndex < 0 ||
        newIndex > images.length) {
      return;
    }

    if (newIndex > oldIndex) {
      newIndex--;
    }

    final image = images.removeAt(oldIndex);
    images.insert(newIndex, image);

    state = state.copyWith(images: images);
  }

  void _updateImage(
    String localId,
    ImageUploadItem Function(ImageUploadItem image) update,
  ) {
    state = state.copyWith(
      images: state.images.map((image) {
        return image.localId == localId ? update(image) : image;
      }).toList(),
    );
  }

  Future<PresignedUploadRequest> _buildUploadRequest(
    List<ImageUploadItem> images,
  ) async {
    final files = await Future.wait(
      images.map((image) async {
        return UploadFileRequest(
          clientId: image.localId,
          fileName: image.file.name,
          contentType:
              lookupMimeType(image.file.name) ?? 'application/octet-stream',
          fileSize: await image.file.length(),
        );
      }),
    );

    return PresignedUploadRequest(files: files);
  }

  Future<Map<String, PresignedUploadItem>> _requestUploadUrls(
    List<ImageUploadItem> images,
    UploadPurpose purpose,
  ) async {
    if (images.isEmpty) return {};

    // Update individual image statuses.
    for (final image in images) {
      _updateImage(
        image.localId,
        (item) => item.copyWith(
          status: ImageUploadStatus.requestingUrl,
          errorMessage: null,
        ),
      );
    }

    try {
      // Build request.
      final request = await _buildUploadRequest(images);
      debugPrint('Upload request: ${request.toJson()}');

      // Call backend.
      final response = switch (purpose) {
        UploadPurpose.product => await _repo.requestProductUpload(request),
        UploadPurpose.avatar => await _repo.requestAvatarUpload(request),
      };

      final uploads = response.data?.uploads;

      if (uploads == null) {
        throw Exception('Backend returned an empty upload response');
      }

      // Match response items using clientId.
      final uploadMap = <String, PresignedUploadItem>{};

      for (final upload in uploads) {
        if (uploadMap.containsKey(upload.clientId)) {
          throw Exception('Duplicate clientId in upload response');
        }

        uploadMap[upload.clientId] = upload;
      }

      // Ensure every requested image has a corresponding response.
      if (uploadMap.length != images.length ||
          images.any((image) => !uploadMap.containsKey(image.localId))) {
        throw Exception('Missing or invalid presigned upload response');
      }

      // Save uploadId to each corresponding image.
      for (final image in images) {
        final upload = uploadMap[image.localId]!;

        _updateImage(
          image.localId,
          (item) => item.copyWith(uploadId: upload.uploadId),
        );
      }

      return uploadMap;
    } catch (error, stackTrace) {
      for (final image in images) {
        _updateImage(
          image.localId,
          (item) => item.copyWith(
            status: ImageUploadStatus.failure,
            errorMessage: error.toString(),
          ),
        );
        if (error is DioException) {
          debugPrint('URL: ${error.requestOptions.uri}');
          debugPrint('Status: ${error.response?.statusCode}');
          debugPrint('Body: ${error.response?.data}');
        }
      }

      debugPrint('Error requesting upload URLs: $error');
      debugPrintStack(stackTrace: stackTrace);

      rethrow;
    }
  }

  // Future<void> _uploadToR2(
  //   ImageUploadItem image,
  //   PresignedUploadItem presigned,
  // ) async {
  //   try {
  //     _updateImage(
  //       image.localId,
  //       (item) => item.copyWith(
  //         status: ImageUploadStatus.uploading,
  //         progress: 0,
  //         errorMessage: null,
  //       ),
  //     );

  //     await _repo.uploadToR2(
  //       uploadUrl: presigned.uploadUrl,
  //       file: image.file,
  //       contentType:
  //           lookupMimeType(image.file.name) ?? 'application/octet-stream',
  //       onProgress: (progress) {
  //         _updateImage(
  //           image.localId,
  //           (item) => item.copyWith(progress: progress),
  //         );
  //       },
  //     );

  //     _updateImage(
  //       image.localId,
  //       (item) =>
  //           item.copyWith(status: ImageUploadStatus.uploaded, progress: 1),
  //     );
  //   } catch (error, stackTrace) {
  //     _updateImage(
  //       image.localId,
  //       (item) => item.copyWith(
  //         status: ImageUploadStatus.failure,
  //         errorMessage: error.toString(),
  //       ),
  //     );

  //     debugPrint('Error uploading ${image.file.name}: $error');
  //     debugPrintStack(stackTrace: stackTrace);
  //   }
  // }
  Future<void> _uploadToR2(
    ImageUploadItem image,
    PresignedUploadItem presigned,
  ) async {
    try {
      _updateImage(
        image.localId,
        (item) => item.copyWith(
          status: ImageUploadStatus.uploading,
          progress: 0,
          errorMessage: null,
        ),
      );

      await _repo.uploadToR2(
        uploadUrl: presigned.uploadUrl,
        file: image.file,
        contentType:
            lookupMimeType(image.file.name) ?? 'application/octet-stream',
        onProgress: (progress) {
          _updateImage(
            image.localId,
            (item) => item.copyWith(progress: progress),
          );
        },
      );

      _updateImage(
        image.localId,
        (item) =>
            item.copyWith(status: ImageUploadStatus.uploaded, progress: 1),
      );
    } catch (error, stackTrace) {
      _updateImage(
        image.localId,
        (item) => item.copyWith(
          status: ImageUploadStatus.failure,
          errorMessage: error.toString(),
        ),
      );

      debugPrint('[R2] Failed: ${image.file.name}');
      debugPrint('[R2] Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      rethrow;
    }
  }

  Future<void> _confirmUploads(List<ImageUploadItem> images) async {
    final uploadedImages = images.where((image) {
      return state.images.any(
        (item) =>
            item.localId == image.localId &&
            item.status == ImageUploadStatus.uploaded,
      );
    }).toList();

    if (uploadedImages.isEmpty) return;

    for (final image in uploadedImages) {
      _updateImage(
        image.localId,
        (item) => item.copyWith(
          status: ImageUploadStatus.confirming,
          errorMessage: null,
        ),
      );
    }

    try {
      final request = CompleteUploadRequest(
        uploadIds: uploadedImages.map((image) => image.uploadId!).toList(),
      );

      final response = await _repo.confirmUpload(request);
      debugPrint('[CONFIRM] Success: ${response.success}');
      debugPrint('[CONFIRM] Data: ${response.data}');
      final results = response.data?.uploads;

      debugPrint('[CONFIRM] Success: ${response.success}');
      debugPrint('[CONFIRM] Data: ${response.data}');

      for (final result in results ?? []) {
        debugPrint(
          '[CONFIRM] uploadId=${result.uploadId}, '
          'status=${result.status}, '
          'message=${result.message}',
        );
      }

      if (results == null) {
        throw Exception('Backend returned an empty confirmation response');
      }

      final resultMap = {for (final result in results) result.uploadId: result};

      for (final image in uploadedImages) {
        final result = resultMap[image.uploadId];

        if (result == null) {
          _updateImage(
            image.localId,
            (item) => item.copyWith(
              status: ImageUploadStatus.uploaded,
              errorMessage: 'Missing confirmation result',
            ),
          );
          continue;
        }

        if (result.status == UploadStatus.UPLOADED) {
          _updateImage(
            image.localId,
            (item) => item.copyWith(
              status: ImageUploadStatus.success,
              errorMessage: null,
            ),
          );
        } else {
          _updateImage(
            image.localId,
            (item) => item.copyWith(
              status: ImageUploadStatus.failure,
              errorMessage: result.message ?? 'Upload confirmation failed',
            ),
          );
        }
      }
    } catch (error, stackTrace) {
      for (final image in uploadedImages) {
        _updateImage(
          image.localId,
          (item) => item.copyWith(
            status: ImageUploadStatus.uploaded,
            errorMessage: error.toString(),
          ),
        );
      }

      debugPrint('[CONFIRM] Error: $error');
      debugPrintStack(stackTrace: stackTrace);

      rethrow;
    }
  }

  Future<List<String>?> uploadAndConfirmImages(
    List<XFile> files, {
    UploadPurpose purpose = UploadPurpose.product,
  }) async {
    if (files.isEmpty) return [];

    final newImages = files
        .map((file) => ImageUploadItem(localId: const Uuid().v4(), file: file))
        .toList();

    state = state.copyWith(images: [...state.images, ...newImages]);

    try {
      // Step 1: Request presigned URLs.
      debugPrint('[UPLOAD] Step 1: Requesting presigned URLs');

      final presignedMap = await _requestUploadUrls(newImages, purpose);

      debugPrint('[UPLOAD] Step 1 completed');

      // Step 2: Upload to R2.
      debugPrint('[UPLOAD] Step 2: Uploading to R2');

      await Future.wait(
        newImages.map(
          (image) => _uploadToR2(image, presignedMap[image.localId]!),
        ),
      );

      final localIds = newImages.map((image) => image.localId).toSet();

      var currentImages = state.images
          .where((image) => localIds.contains(image.localId))
          .toList();

      final failedUploads = currentImages.where(
        (image) => image.status != ImageUploadStatus.uploaded,
      );

      if (failedUploads.isNotEmpty) {
        for (final image in failedUploads) {
          debugPrint(
            '[UPLOAD] ${image.file.name}: '
            '${image.status} - ${image.errorMessage}',
          );
        }
        return null;
      }

      debugPrint('[UPLOAD] Step 2 completed');

      // Step 3: Confirm uploads.
      debugPrint('[UPLOAD] Step 3: Confirming uploads');

      await _confirmUploads(currentImages);

      currentImages = state.images
          .where((image) => localIds.contains(image.localId))
          .toList();

      final failedConfirmations = currentImages.where(
        (image) => image.status != ImageUploadStatus.success,
      );

      if (failedConfirmations.isNotEmpty) {
        for (final image in failedConfirmations) {
          debugPrint(
            '[UPLOAD] Confirmation failed for ${image.file.name}: '
            '${image.status} - ${image.errorMessage}',
          );
        }
        return null;
      }

      debugPrint('[UPLOAD] All images uploaded and confirmed successfully');

      return currentImages.map((image) => image.uploadId!).toList();
    } catch (error, stackTrace) {
      debugPrint('[UPLOAD] Workflow failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      return null;
    }
  }
}
