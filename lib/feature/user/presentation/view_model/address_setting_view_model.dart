import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/request/address_request.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/data/repo/user_repository.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/address_setting_state.dart';
import 'package:restaurant_app_fe/share/api_response.dart';

final addressSettingViewModelProvider =
    NotifierProvider.autoDispose<AddressSettingViewModel, AddressSettingState>(
      AddressSettingViewModel.new,
    );

class AddressSettingViewModel extends Notifier<AddressSettingState> {
  @override
  AddressSettingState build() => const AddressSettingState();

  Future<void> addAddress(AddressRequest request) {
    return _submit(() => ref.read(userRepositoryProvider).addAddress(request));
  }

  Future<void> removeAddress(String addressId) {
    return _submit(
      () => ref.read(userRepositoryProvider).removeAddress(addressId),
    );
  }

  Future<void> setDefaultAddress(String addressId) {
    return _submit(
      () => ref.read(userRepositoryProvider).setDefaultAddress(addressId),
    );
  }

  Future<void> _submit(
    Future<ApiResponse<UserInfoResponse>> Function() call,
  ) async {
    // always passes through submitting, so two successes in a row
    // still trigger ref.listen
    state = state.copyWith(
      status: AddressSettingStatus.submitting,
      errorMessage: null,
    );

    try {
      final response = await call();
      final updated = response.data!;

      ref.read(authViewModelProvider.notifier).updateUser(updated);

      state = state.copyWith(
        status: AddressSettingStatus.success,
        response: updated,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: AddressSettingStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
