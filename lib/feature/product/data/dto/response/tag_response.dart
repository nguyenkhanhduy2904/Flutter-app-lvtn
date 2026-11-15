import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';

part 'tag_response.freezed.dart';

part 'tag_response.g.dart';

@freezed
abstract class TagResponse with _$TagResponse {
  const factory TagResponse({
    required String id,
    required String name,
    required TagStatus status,
  }) = _TagResponse;

  factory TagResponse.fromJson(Map<String, dynamic> json) =>
      _$TagResponseFromJson(json);
}
