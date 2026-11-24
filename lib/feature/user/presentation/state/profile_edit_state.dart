import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_state.freezed.dart';


enum ProfileSubmitStatus{ idle, submitting, success, failure}

@freezed
abstract class ProfileEditState with _$ProfileEditState {
  const factory ProfileEditState({
    @Default(ProfileSubmitStatus.idle) ProfileSubmitStatus status,
    String? error,

    
  }) = _ProfileEditState;

  
}