import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/response/create_review_response.dart';

part 'post_review_state.freezed.dart';

enum PostReviewStatus { idle, submitting, failure, success }

@freezed
abstract class PostReviewState with _$PostReviewState {
  const factory PostReviewState({
    @Default(PostReviewStatus.idle) PostReviewStatus postStatus,
    String? errorMessage,
    CreateReviewResponse? response,
  }) = _PostReviewState;

}
