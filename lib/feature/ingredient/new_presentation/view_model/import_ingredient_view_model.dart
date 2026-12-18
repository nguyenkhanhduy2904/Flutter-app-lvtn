import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/import_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/import_ingredient_state.dart';

final importIngredientViewModelProvider =
    NotifierProvider<ImportIngredientViewModel, ImportIngredientState>(
      ImportIngredientViewModel.new,
    );

class ImportIngredientViewModel extends Notifier<ImportIngredientState> {
  @override
  ImportIngredientState build() {
    return const ImportIngredientState();
  }

  Future<void> importIngredient({
    required String ingredientId,
    required String branchId,
    required Decimal quantity,
  }) async {
    if (state.importStatus == ImportIngredientSubmitStatus.submitting) return;

    state = state.copyWith(
      importStatus: ImportIngredientSubmitStatus.submitting,
      errorMessage: null,
    );

    try {
      final result = await ref
          .read(ingredientRepositoryProvider)
          .importIngredient(
            ImportIngredientRequest(
              ingredientId: ingredientId,
              branchId: branchId,
              quantity: quantity,
            ),
          );

      state = state.copyWith(
        importStatus: ImportIngredientSubmitStatus.success,
        response: result.data,
      );
    } catch (error, stackTrace) {
      debugPrint('Import ingredient error: $error');
      debugPrintStack(stackTrace: stackTrace);

      state = state.copyWith(
        importStatus: ImportIngredientSubmitStatus.failure,
        errorMessage: _messageFrom(error),
      );
    }
  }

  void reset() {
    state = const ImportIngredientState();
  }

  String _messageFrom(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['message'] is String) {
        return data['message'] as String;
      }
    }
    return 'Error importing ingredient';
  }
}
