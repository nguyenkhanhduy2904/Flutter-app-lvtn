import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/register_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';

final registerViewModelProvider =
    NotifierProvider<RegisterViewModel, RegisterState>(RegisterViewModel.new);

class RegisterViewModel extends Notifier<RegisterState> {
  @override
  RegisterState build() {
    return const RegisterState();
  }

  Future<void> register({
    required String email,
    required String password,
    required String displayName,
    String? phone,
    String? gender,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final response = await ref
          .read(authRepositoryProvider)
          .register(email: email, password: password, displayName: displayName);

      await ref
          .read(authViewModelProvider.notifier)
          .onAuthenticated(response.data!);

      state = state.copyWith(isLoading: false);
    } on DioException catch (error, stackTrace) {
      state = state.copyWith(
        isLoading: false,
        errorMessage:
            error.response?.data?['message']?.toString() ?? error.message,
      );

      debugPrint('Status: ${error.response?.statusCode}');
      debugPrint('Data: ${error.response?.data}');
      debugPrintStack(stackTrace: stackTrace);
    } catch (error, stackTrace) {
      state = state.copyWith(isLoading: false, errorMessage: error.toString());

      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
