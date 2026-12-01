// import 'package:decimal/decimal.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
// import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
// import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_submit_form_state.dart';
// import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/product_submit_view_model.dart';
// import 'package:restaurant_app_fe/feature/upload/presentation/view_model/image_upload_view_model.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';

// import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_image_picker.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_multiple_select.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
// import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';

// class ProductFormPage extends ConsumerStatefulWidget {
//   const ProductFormPage({super.key, this.product});

//   final ProductResponse? product;

//   @override
//   ConsumerState<ProductFormPage> createState() => _ProductFormPageState();
// }

// class _ProductFormPageState extends ConsumerState<ProductFormPage> {
//   final nameController = TextEditingController();
//   final descController = TextEditingController();
//   final unitPriceController = TextEditingController();

//   final Set<String> _selectedTagIds = {};

//   final Set<String> _selectedIngredientIds = {};

//   final Map<String, double> _ingredientMap = {};

//   List<XFile> _showcaseImages = [];

//   final Map<String, TextEditingController> _quantityControllers = {};

//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref.read(productSubmitViewModelProvider.notifier).loadFormData();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(productSubmitViewModelProvider);

//     ref.listen(productSubmitViewModelProvider, (previous, next) {
//       if (previous?.submitStatus != ProductSubmitStatus.success &&
//           next.submitStatus == ProductSubmitStatus.success) {
//         Navigator.of(context).pop(true);
//       }
//       if (previous?.submitStatus != ProductSubmitStatus.failure &&
//           next.submitStatus == ProductSubmitStatus.failure) {
//         AppToast.error(context, next.formError ?? 'Failed to create product');
//       }
//     });

//     return Scaffold(
//       appBar: AppAppBar(title: "Product form page", leading: AppBackButton()),
//       body: _buildBody(state),
//     );
//   }

//   @override
//   void dispose() {
//     for (final controller in _quantityControllers.values) {
//       controller.dispose();
//     }

//     nameController.dispose();
//     descController.dispose();
//     unitPriceController.dispose();
//     super.dispose();
//   }

//   Widget _buildBody(ProductSubmitFormState state) {
//     return AppLoadingOverlay(
//       isLoading: state.formStatus == ProductFormLoadStatus.loading,
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             _buildImagePickerArea(),
//             const SizedBox(height: 24),

//             _buildProductForm(state),
//             const SizedBox(height: 24),

//             _buildIngredientTableMap(state),
//             const SizedBox(height: 24),

//             AppButton(label: "Submit", onPressed: _submitProduct),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildImagePickerArea() {
//     return AppSection(
//       title: "Image Picker",
//       child: AppImagePicker(
//         images: _showcaseImages,
//         onChanged: (images) {
//           setState(() {
//             _showcaseImages = images;
//           });
//         },
//       ),
//     );
//   }

//   Widget _buildProductForm(ProductSubmitFormState state) {
//     final options = state.tags.map((tag) {
//       return AppSelectOption(value: tag.id, label: tag.name);
//     }).toList();

//     return AppSection(
//       title: "Form",
//       child: Column(
//         children: [
//           AppInputField(label: "Name", controller: nameController),
//           AppInputField(label: "Description", controller: descController),
//           AppInputField(
//             label: "Price",
//             controller: unitPriceController,
//             keyboardInputType: TextInputType.numberWithOptions(signed: true),
//           ),
//           AppMultipleSelect(
//             label: "Tag",
//             options: options,
//             selectedValues: _selectedTagIds,
//             onChanged: (values) {
//               setState(() {
//                 _selectedTagIds
//                   ..clear()
//                   ..addAll(values);
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildIngredientTableMap(ProductSubmitFormState state) {
//     final options = state.ingredients.map((ingredient) {
//       return AppSelectOption<String>(
//         value: ingredient.id,
//         label: ingredient.name,
//       );
//     }).toList();

//     final selectedIngredients = state.ingredients
//         .where((ingredient) => _selectedIngredientIds.contains(ingredient.id))
//         .toList();

//     final columns = [
//       AppTableColumn<IngredientDto>(
//         title: "Ingredient",
//         builder: (ingredient) => Text(ingredient.name),
//       ),
//       AppTableColumn<IngredientDto>(
//         title: "Quantity",
//         builder: (ingredient) {
//           final controller = _quantityControllers.putIfAbsent(
//             ingredient.id,
//             () => TextEditingController(),
//           );

//           return SizedBox(
//             width: 120,
//             child: AppInputField(
//               controller: controller,
//               keyboardInputType: const TextInputType.numberWithOptions(
//                 decimal: true,
//               ),
//               placeholder: "0.0",
//             ),
//           );
//         },
//       ),
//     ];

//     return AppSection(
//       title: "Ingredient Map",
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           AppMultipleSelect<String>(
//             label: "Ingredients",
//             options: options,
//             selectedValues: _selectedIngredientIds,
//             onChanged: (values) {
//               setState(() {
//                 _selectedIngredientIds
//                   ..clear()
//                   ..addAll(values);

//                 // Remove controllers for ingredients that were deselected.
//                 _quantityControllers.removeWhere((id, controller) {
//                   if (!values.contains(id)) {
//                     controller.dispose();
//                     return true;
//                   }
//                   return false;
//                 });
//               });
//             },
//           ),
//           const SizedBox(height: 16),
//           if (selectedIngredients.isNotEmpty)
//             SizedBox(
//               height: 300,
//               child: AppTable<IngredientDto>(
//                 items: selectedIngredients,
//                 columns: columns,
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   Future<void> _submitProduct() async {
//     // 1. Validate product fields.
//     final productName = nameController.text.trim();
//     final productDesc = descController.text.trim();
//     final priceText = unitPriceController.text.trim();

//     if (productName.isEmpty) {
//       AppToast.error(context, 'Product name is required');
//       return;
//     }

//     Decimal productPrice;

//     try {
//       productPrice = Decimal.parse(priceText);
//     } catch (_) {
//       AppToast.error(context, 'Invalid product price');

//       return;
//     }

//     if (productPrice <= Decimal.zero) {
//       return;
//     }

//     // 2. Collect ingredient quantities.
//     final ingredientMap = <String, double>{};

//     for (final id in _selectedIngredientIds) {
//       final controller = _quantityControllers[id];
//       final quantity = double.tryParse(controller?.text ?? '');

//       if (quantity == null || quantity <= 0) {
//         AppToast.error(
//           context,
//           'Please enter a valid quantity for every ingredient',
//         );

//         return;
//       }

//       ingredientMap[id] = quantity;
//     }

//     // 3. Upload and confirm images.
//     final uploadIds = await ref
//         .read(imageUploadViewModelProvider.notifier)
//         .uploadAndConfirmImages(_showcaseImages);

//     if (!mounted) return;

//     if (uploadIds == null) {
//       AppToast.error(context, 'Image upload failed');
//       return;
//     }

//     // 4. Map image order to upload ID.
//     final images = <int, String>{
//       for (int i = 0; i < uploadIds.length; i++) i: uploadIds[i],
//     };

//     // 5. Create product.
//     await ref
//         .read(productSubmitViewModelProvider.notifier)
//         .createProduct(
//           name: productName,
//           description: productDesc.isEmpty ? null : productDesc,
//           unitPrice: productPrice,
//           tagIds: _selectedTagIds,
//           ingredientMap: ingredientMap,
//           images: images,
//         );
//   }
// }



  






//   // Widget _buildIngredientTableMap(ProductSubmitFormState state) {
//   //   final columns = [
//   //     AppTableColumn<IngredientDto>(
//   //       title: "Ingredient",
//   //       builder: (ingredient) => Text(ingredient.name),
//   //     ),
//   //     AppTableColumn<IngredientDto>(
//   //       title: "Quantity",
//   //       builder: (ingredient) {
//   //         final controller = _quantityControllers.putIfAbsent(
//   //           ingredient.id,
//   //           () => TextEditingController(),
//   //         );

//   //         return SizedBox(
//   //           width: 120,
//   //           child: AppInputField(
//   //             controller: controller,
//   //             keyboardInputType: const TextInputType.numberWithOptions(
//   //               decimal: true,
//   //             ),
//   //             placeholder: "0.0",
//   //           ),
//   //         );
//   //       },
//   //     ),
//   //   ];

//   //   return SizedBox(
//   //     height: 300,
//   //     child: AppTable<IngredientDto>(
//   //       items: state.ingredients,
//   //       columns: columns,
//   //     ),
//   //   );
//   // }

