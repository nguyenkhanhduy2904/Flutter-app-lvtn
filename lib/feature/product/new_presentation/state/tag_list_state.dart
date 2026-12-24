import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';

part 'tag_list_state.freezed.dart';

@freezed
abstract class TagListState with _$TagListState {
  const TagListState._();

  const factory TagListState({
    @Default(TagListLoadStatus.initial) TagListLoadStatus status,
    @Default([]) List<TagResponse> tags,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalItems,
    @Default(1) int totalPage,
    String? searchName,
    String? errorMessage,
    // separate from status, so loading more doesn't hide the current list
    @Default(TagListLoadStatus.initial) TagListLoadStatus loadMoreStatus,
  }) = _TagListState;

  bool get hasMore => page < totalPage;
}
