import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/ingredient_status.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/create_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/update_ingredient_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_submit_form_state.dart';

final ingredientSubmitViewModelProvider =
    NotifierProvider<IngredientSubmitViewModel, IngredientSubmitFormState>(
      IngredientSubmitViewModel.new,
    );

class IngredientSubmitViewModel extends Notifier<IngredientSubmitFormState> {
  @override
  IngredientSubmitFormState build() {
    return IngredientSubmitFormState();
  }

  Future<void> createIngredient({
    required String name,
    String? description,
    required String unit,
  }) async {
    state = state.copyWith(submitStatus: IngredientSubmitStatus.submitting);
    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.createIngredient(
        CreateIngredientRequest(
          name: name,
          unit: unit,
          description: description,
        ),
      );
      state = state.copyWith(
        submitStatus: IngredientSubmitStatus.success,
        ingredient: response.data?.ingredientDto,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        submitStatus: IngredientSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> updateIngredient({
    required String id,
    String? name,
    String? description,
    String? unit,
    IngredientStatus? status,
  }) async {
    state = state.copyWith(submitStatus: IngredientSubmitStatus.submitting);
    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.updateIngredient(
        id,
        UpdateIngredientRequest(
          name: name,
          description: description,
          unit: unit,
          status: status,
        ),
      );

      state = state.copyWith(
        submitStatus: IngredientSubmitStatus.success,
        ingredient: response.data?.ingredientDto,
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        submitStatus: IngredientSubmitStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
