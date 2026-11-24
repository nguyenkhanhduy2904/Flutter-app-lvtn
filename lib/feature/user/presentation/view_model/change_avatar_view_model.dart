import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/change_avatar_state.dart';

final changeAvatarViewModelProvider =
    NotifierProvider<ChangeAvatarViewModel, ChangeAvatarState>(
      ChangeAvatarViewModel.new,
    );

class ChangeAvatarViewModel extends Notifier<ChangeAvatarState> {
  @override
  ChangeAvatarState build() {
    return ChangeAvatarState();
  }

  Future<void> changeAvatar(String uploadId) async {
    state = state.copyWith(
      status: ChangeAvatarStatus.submitting,
      errorStatus: null,
    );

    try {
      final repo = ref.read(userRepositoryProvider);
      final response = await repo.changeAvatar(uploadId: uploadId);

      state = state.copyWith(
        status: ChangeAvatarStatus.success,
        newUrl: response.data!.avatarUrl,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: ChangeAvatarStatus.failure,
        errorStatus: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
