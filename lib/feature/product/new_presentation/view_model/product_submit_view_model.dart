import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/create_product_request.dart';
import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_submit_form_state.dart';

// final productSubmitViewModelProvider =
//     NotifierProvider<ProductSubmitViewModel, ProductSubmitFormState>(
//       ProductSubmitViewModel.new,
//     );

// class ProductSubmitViewModel extends Notifier<ProductSubmitFormState> {
//   @override
//   ProductSubmitFormState build() {
//     return ProductSubmitFormState();
//   }

//   Future<void> createProduct({
//     required String name,
//     required Decimal unitPrice,
//     String? description,
//     required Set<String> tagIds,
//     Map<String, double>? ingredientMap,
//     Map<int, String>? images,
//   }) async {
//     state = state.copyWith(submitStatus: ProductSubmitStatus.submitting);

//     try {
//       final repo = ref.read(productRepositoryProvider);
//       final response = await repo.createProduct(
//         CreateProductRequest(
//           name: name,
//           unitPrice: unitPrice,
//           description: description,
//           tagIds: tagIds,
//           ingredientMap: ingredientMap,
//           images: images,
//         ),
//       );

//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.success,
//         product: response.data,
//       );
//     } on DioException catch (e, stackTrace) {
//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.failure,
//         submitError: e.response?.data?.toString() ?? e.message,
//       );

//       debugPrint('[PRODUCT] Type: ${e.type}');
//       debugPrint('[PRODUCT] Message: ${e.message}');
//       debugPrint('[PRODUCT] Status: ${e.response?.statusCode}');
//       debugPrint('[PRODUCT] Response: ${e.response?.data}');
//       debugPrint('[PRODUCT] Request: ${e.requestOptions.uri}');
//       debugPrintStack(stackTrace: stackTrace);
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.failure,
//         submitError: error.toString(),
//       );

//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }

//   Future<void> loadFormData() async {
//     state = state.copyWith(
//       formStatus: ProductFormLoadStatus.loading,
//       formError: null,
//     );

//     try {
//       final tagRepo = ref.read(productRepositoryProvider);
//       final ingredientRepo = ref.read(ingredientRepositoryProvider);

//       final tagResponse = await tagRepo.getTagList(null, 0, 20);

//       final ingredientReponse = await ingredientRepo.getIngredientList(
//         null,
//         0,
//         20,
//       );

//       state = state.copyWith(
//         formStatus: ProductFormLoadStatus.success,
//         tags: tagResponse.data?.content ?? [],
//         ingredients: ingredientReponse.data?.content ?? [],
//       );
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         formStatus: ProductFormLoadStatus.failure,
//         formError: error.toString(),
//       );
//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }
// }
