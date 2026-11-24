import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/request/ingredient_list_request.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/tag_list_request.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_detail_state.dart';

final productDetailViewModelProvider =
    NotifierProvider<ProductDetailViewModel, ProductDetailState>(
      ProductDetailViewModel.new,
    );

class ProductDetailViewModel extends Notifier<ProductDetailState> {
  @override
  ProductDetailState build() {
    return ProductDetailState();
  }

  Future<void> getProductDetail({required String id}) async {
    state = state.copyWith(
      status: ProductInfoLoadStatus.loading,
      errorMessage: null,
    );

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getProductDetail(id);

      final product = response.data;

      if (product == null) {
        throw Exception('Product not found');
      }

      // Extract IDs from the product
      final tagIds = product.tagIds.toList();
      final ingredientIds = product.ingredientMap.keys.toList();

      // Save product information
      state = state.copyWith(product: product);

      // Fetch tags and ingredients concurrently
      await Future.wait([getTags(tagIds), getIngredients(ingredientIds)]);

      state = state.copyWith(status: ProductInfoLoadStatus.success);
    } catch (error, stackTrace) {
      state = state.copyWith(
        status: ProductInfoLoadStatus.failure,
        errorMessage: error.toString(),
      );

      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getTags(List<String> tagIds) async {
    state = state.copyWith(tagStatus: TagListLoadStatus.loading);

    try {
      final repo = ref.read(productRepositoryProvider);
      final response = await repo.getTags(TagListRequest(tagIds: tagIds));

      state = state.copyWith(
        tagStatus: TagListLoadStatus.success,
        tags: response.data ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        tagStatus: TagListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  Future<void> getIngredients(List<String> ingredientIds) async {
    state = state.copyWith(ingredientStatus: IngredientListLoadStatus.loading);

    try {
      final repo = ref.read(ingredientRepositoryProvider);
      final response = await repo.getList(
        IngredientListRequest(ingredientIds: ingredientIds),
      );

      state = state.copyWith(
        ingredientStatus: IngredientListLoadStatus.success,
        ingredients: response.data ?? [],
      );
    } catch (error, stackTrace) {
      state = state.copyWith(
        ingredientStatus: IngredientListLoadStatus.failure,
        errorMessage: error.toString(),
      );
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
