import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/tag_state.dart';

final tagViewModelProvider = NotifierProvider<TagViewModel, TagState>(
  TagViewModel.new,
);

class TagViewModel extends Notifier<TagState> {
  @override
  TagState build() {
    return const TagState();
  }

  Future<void> createTag({required String name}) async {
    state = state.copyWith(status: TagSubmitStatus.submitting);
    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.createTag(name: name);
      state = state.copyWith(
        status: TagSubmitStatus.success,
        errorMessage: null,
        response: response.data,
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

  // Future<void> getTagList()async{
  //   state = state.copyWith(is)
  // }

  Future<void> updateTag({
    required String id,
    String? name,
    TagStatus? status,
  }) async {
    state = state.copyWith(status: TagSubmitStatus.submitting);
    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.updateTag(
        id,
        UpdateTagRequest(name: name, status: status),
      );

      state = state.copyWith(status: TagSubmitStatus.success, response: response.data);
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
