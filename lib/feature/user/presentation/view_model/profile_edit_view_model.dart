import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/profile_edit_state.dart';

final profileEditViewModelProvider =
    NotifierProvider<ProfileEditViewModel, ProfileEditState>(
      ProfileEditViewModel.new,
    );

class ProfileEditViewModel extends Notifier<ProfileEditState> {
  @override
  ProfileEditState build() {
    return ProfileEditState();
  }

  Future<void> editProfile(
    String? displayName,
    String? phone,
    GenderEnum? gender,
  ) async {
    state = state.copyWith(status: ProfileSubmitStatus.submitting, error: null);

    try {
      final repo = ref.read(userRepositoryProvider);
      final response = await repo.editProfile(displayName, phone, gender);

      ref.read(authViewModelProvider.notifier).updateUser(response.data!);
      state = state.copyWith(status: ProfileSubmitStatus.success);
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: ProfileSubmitStatus.failure,
        error: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
