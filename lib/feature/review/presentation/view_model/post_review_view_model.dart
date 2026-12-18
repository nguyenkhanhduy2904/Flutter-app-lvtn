import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/review/data/dto/request/create_review_request.dart';
import 'package:restaurant_app_fe/feature/review/data/repo/review_repository.dart';
import 'package:restaurant_app_fe/feature/review/presentation/state/post_review_state.dart';

final postReviewViewModelProvider =
    NotifierProvider<PostReviewViewModel, PostReviewState>(
      PostReviewViewModel.new,
    );

class PostReviewViewModel extends Notifier<PostReviewState> {
  @override
  PostReviewState build() {
    return PostReviewState();
  }

  Future<void> postReview(CreateReviewRequest request) async {
    state = state.copyWith(
      postStatus: PostReviewStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(reviewRepositoryProvider);
      final response = await repo.postReview(request);

      state = state.copyWith(
        postStatus: PostReviewStatus.success,
        response: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        postStatus: PostReviewStatus.failure,
        errorMessage: "Error posting review",
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
