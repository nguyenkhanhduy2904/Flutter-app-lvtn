import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_avatar_state.freezed.dart';

enum ChangeAvatarStatus { idle, submitting, success, failure }

@freezed
abstract class ChangeAvatarState with _$ChangeAvatarState {
  const factory ChangeAvatarState({
    @Default(ChangeAvatarStatus.idle) ChangeAvatarStatus status,
    String? errorStatus,
    String? newUrl
  }) = _ChangeAvatarState;
}
