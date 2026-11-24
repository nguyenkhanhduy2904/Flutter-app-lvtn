import 'package:freezed_annotation/freezed_annotation.dart';

part 'avatar_change_response.freezed.dart';
part 'avatar_change_response.g.dart';

@freezed
abstract class AvatarChangeResponse with _$AvatarChangeResponse {
  const factory AvatarChangeResponse({
    required String message,
    required String avatarUrl,
  }) = _AvatarChangeResponse;

  factory AvatarChangeResponse.fromJson(Map<String, dynamic> json) =>
      _$AvatarChangeResponseFromJson(json);
}
