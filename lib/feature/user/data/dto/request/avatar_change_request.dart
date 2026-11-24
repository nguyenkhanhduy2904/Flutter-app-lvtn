import 'package:freezed_annotation/freezed_annotation.dart';

part 'avatar_change_request.freezed.dart';
part 'avatar_change_request.g.dart';

@freezed
abstract class AvatarChangeRequest with _$AvatarChangeRequest {
  const factory AvatarChangeRequest({required String uploadId}) =
      _AvatarChangeRequest;

  factory AvatarChangeRequest.fromJson(Map<String, dynamic> json) =>
      _$AvatarChangeRequestFromJson(json);
}
