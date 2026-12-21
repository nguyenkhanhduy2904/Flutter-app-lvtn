import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/review/data/repo/review_repository.dart';
import 'package:restaurant_app_fe/feature/review/presentation/state/review_list_by_product_state.dart';

final reviewListByProductViewModelProvider =
    NotifierProvider.autoDispose<
      ReviewListByProductViewModel,
      ReviewListByProductState
    >(ReviewListByProductViewModel.new);

class ReviewListByProductViewModel extends Notifier<ReviewListByProductState> {
  @override
  ReviewListByProductState build() {
    return ReviewListByProductState();
  }

  Future<void> getReviewByProductId({
    required String productId,
    int size = 20,
    int page = 1,
  }) async {
    state = state.copyWith(
      listStatus: ReviewListLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(reviewRepositoryProvider);
      final response = await repo.getReviewByProductId(productId, page, size);

      if (!ref.mounted) return;

      state = state.copyWith(
        listStatus: ReviewListLoadStatus.success,
        response: response.data?.content ?? [],
        totalPage: response.data?.totalPages ?? 1,
        currentPage: page,
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;

      state = state.copyWith(
        listStatus: ReviewListLoadStatus.failure,
        errorMessage: "Error loading review",
      );

      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
