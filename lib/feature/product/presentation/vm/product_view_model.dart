
// import 'package:decimal/decimal.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:restaurant_app_fe/feature/branch/data/repo/branch_repository.dart';
// import 'package:restaurant_app_fe/feature/ingredient/data/repo/ingredient_repository.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/product_status.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/request/create_product_request.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/request/update_product_request.dart';
// import 'package:restaurant_app_fe/feature/product/data/repo/product_repository.dart';
// import 'package:restaurant_app_fe/feature/product/presentation/state/product_state.dart';

// final productViewModelProvider =
//     NotifierProvider<ProductViewModel, ProductState>(ProductViewModel.new);

// class ProductViewModel extends Notifier<ProductState> {
//   @override
//   ProductState build() {
//     return const ProductState();
//   }

//   Future<void> createProduct({
//     required String name,
//     required Decimal unitPrice,
//     String? description,
//     required Set<String> tagIds,
//     Map<String, double>? ingredientMap,
//     Map<int, String>? images,
//     required bool availableAtEveryBranch,
//     Set<String>? excludedBranchIds,
//   }) async {
//     state = state.copyWith(
//       submitStatus: ProductSubmitStatus.submitting,
//       errorMessage: null,
//     );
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
//           // availableAtEveryBranch: availableAtEveryBranch,
//           // excludedBranchIds: excludedBranchIds,
//         ),
//       );

//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.success,
//         response: response.data,
//       );
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.failure,
//         errorMessage: error.toString(),
//       );
//       debugPrint('Error type: ${error.runtimeType}');
//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }

//   Future<void> loadFormData() async {
//     state = state.copyWith(formLoadStatus: FormLoadStatus.loading);
//     try {
//       final tagRepo = ref.read(productRepositoryProvider);
//       final branchRepo = ref.read(branchRepositoryProvider);
//       final ingredientRepo = ref.read(ingredientRepositoryProvider);

//       final tagPage = await tagRepo.getTagList(null, 0, 20);
//       final branchPage = await branchRepo.getBranchesList(null, 0, 20);
//       final ingredientPage = await ingredientRepo.getIngredientList(
//         null,
//         0,
//         20,
//       );

//       final tagList = tagPage.data?.content ?? [];
//       final branchList = branchPage.data?.content ?? [];
//       final ingredientList = ingredientPage.data?.content ?? [];

//       state = state.copyWith(
//         formLoadStatus: FormLoadStatus.success,
//         tags: tagList,
//         branches: branchList,
//         ingredients: ingredientList,
//       );
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         formLoadStatus: FormLoadStatus.failure,
//         formDataErrorMessage: error.toString(),
//       );
//       debugPrint('Error type: ${error.runtimeType}');
//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }

//   Future<void> getProductDetail({required String id}) async {
//     state = state.copyWith(
//       productLoadStatus: ProductInfoLoadStatus.loading,
//       productLoadErrorMessage: null,
//     );

//     try {
//       final repo = ref.read(productRepositoryProvider);
//       final response = await repo.getProductDetail(id);

//       state = state.copyWith(
//         productLoadStatus: ProductInfoLoadStatus.success,
//         response: response.data,
//       );
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         productLoadStatus: ProductInfoLoadStatus.failure,
//         productLoadErrorMessage: error.toString(),
//       );
//       debugPrint('Error type: ${error.runtimeType}');
//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }

//   Future<void> updateProduct({
//     required String id,
//     String? name,
//     String? description,
//     Decimal? unitPrice,
//     Set<String>? tagIds,
//     Map<String, double>? ingredientMap,
//     bool? availableAtEveryBranch,
//     Set<String>? excludedBranchIds,
//     ProductStatus? status,
//   }) async {
//     state = state.copyWith(
//       submitStatus: ProductSubmitStatus.submitting,
//       errorMessage: null,
//     );

//     try {
//       final repo = ref.read(productRepositoryProvider);
//       final response = await repo.updateProduct(
//         id,
//         UpdateProductRequest(
//           name: name,
//           unitPrice: unitPrice,
//           description: description,
//           tagIds: tagIds,
//           ingredientMap: ingredientMap,
//           images: null,
//           availableAtEveryBranch: availableAtEveryBranch,
//           excludedBranchIds: excludedBranchIds,
//           status: status,
//         ),
//       );

//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.success,
//         response: response.data,
//       );
//     } catch (error, stackTrace) {
//       state = state.copyWith(
//         submitStatus: ProductSubmitStatus.failure,
//         errorMessage: error.toString(),
//       );
//       debugPrint('Error type: ${error.runtimeType}');
//       debugPrint('Error: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     }
//   }
// }
