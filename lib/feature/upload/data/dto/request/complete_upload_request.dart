import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_upload_request.freezed.dart';
part 'complete_upload_request.g.dart';

@freezed
abstract class CompleteUploadRequest with _$CompleteUploadRequest {
  const factory CompleteUploadRequest({required List<String> uploadIds}) =
      _CompleteUploadRequest;

  factory CompleteUploadRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteUploadRequestFromJson(json);
}
