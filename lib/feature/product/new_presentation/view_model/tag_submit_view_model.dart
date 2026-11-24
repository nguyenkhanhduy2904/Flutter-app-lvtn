import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_submit_form_state.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/product_list_view_model.dart';

final tagSubmitViewModelProvider =
    NotifierProvider<TagSubmitViewModel, TagSubmitFormState>(
      TagSubmitViewModel.new,
    );

class TagSubmitViewModel extends Notifier<TagSubmitFormState> {
  @override
  TagSubmitFormState build() {
    return TagSubmitFormState();
  }

  Future<void> createTag({required String name}) async {
    state = state.copyWith(
      status: TagSubmitStatus.submitting,
      errorMessage: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.createTag(name: name);

      state = state.copyWith(
        status: TagSubmitStatus.success,
        tagResponse: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: TagSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> updateTag({
    required String id,
    String? name,
    TagStatus? status,
  }) async {
    state = state.copyWith(
      status: TagSubmitStatus.submitting,
      errorMessage: null,
    );
    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.updateTag(
        id,
        UpdateTagRequest(name: name, status: status),
      );

      state = state.copyWith(
        status: TagSubmitStatus.success,
        tagResponse: response.data,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: TagSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
