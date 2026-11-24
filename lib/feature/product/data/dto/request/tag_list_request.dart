import 'package:freezed_annotation/freezed_annotation.dart';

part 'tag_list_request.freezed.dart';
part 'tag_list_request.g.dart';

@freezed
abstract class TagListRequest with _$TagListRequest {
  const factory TagListRequest({@Default([]) List<String> tagIds}) =
      _TagListRequest;

  factory TagListRequest.fromJson(Map<String, dynamic> json) =>
      _$TagListRequestFromJson(json);
}
