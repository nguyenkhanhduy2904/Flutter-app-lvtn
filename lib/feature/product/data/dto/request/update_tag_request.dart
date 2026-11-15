import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_tag_request.freezed.dart';

part 'update_tag_request.g.dart';

enum TagStatus { ACTIVE, INACTIVE }

@freezed
abstract class UpdateTagRequest with _$UpdateTagRequest {
  const factory UpdateTagRequest({String? name, TagStatus? status}) =
      _UpdateTagRequest;

  factory UpdateTagRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateTagRequestFromJson(json);
}
