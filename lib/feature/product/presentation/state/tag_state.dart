import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';

part 'tag_state.freezed.dart';

// part 'tag_state.g.dart';

enum TagSubmitStatus{
  idle,
  submitting,
  success,
  failure,
}

@freezed
abstract class TagState with _$TagState {
  const factory TagState({
    @Default(TagSubmitStatus.idle) TagSubmitStatus status,
    String? errorMessage,
    TagResponse? response,




  }) = _TagState;

  // factory TagState.fromJson(Map<String, dynamic> json) =>
  //     _$TagStateFromJson(json);
}
