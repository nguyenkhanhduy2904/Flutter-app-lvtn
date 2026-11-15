import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';

part 'tag_list_state.freezed.dart';

part 'tag_list_state.g.dart';

enum TagListLoadStatus { initial, loading, success, failure }

@freezed
abstract class TagListState with _$TagListState {
  const factory TagListState({
    @Default(TagListLoadStatus.initial) TagListLoadStatus status,
    @Default([]) List<TagResponse> tags,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalItems,
    String? searchName,
    String? errorMessage,
  }) = _TagListState;

  factory TagListState.fromJson(Map<String, dynamic> json) =>
      _$TagListStateFromJson(json);
}
