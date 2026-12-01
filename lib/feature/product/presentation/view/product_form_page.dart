// // lib/feature/product/presentation/view/product_form_page.dart
// import 'package:decimal/decimal.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/response/product_response.dart';
// import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
// import 'package:restaurant_app_fe/feature/product/presentation/state/product_state.dart';
// import 'package:restaurant_app_fe/feature/product/presentation/vm/product_view_model.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_button.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_editable_table.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_multi_select.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_switch_tile.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_text_field.dart';
// import 'package:restaurant_app_fe/share/ui/component/app_toast.dart';

// class ProductFormPage extends ConsumerStatefulWidget {
//   const ProductFormPage({super.key, this.summary});

//   final ProductSummaryResponse? summary; //passed summary from some list

//   // final ProductResponse? product; // null = create mode

//   @override
//   ConsumerState<ProductFormPage> createState() => _ProductFormPageState();
// }

// class _ProductFormPageState extends ConsumerState<ProductFormPage> {
//   late final nameController = TextEditingController();
//   late final descriptionController = TextEditingController();
//   late final priceController = TextEditingController();

//   final Set<String> selectedTagIds = {};
//   final Set<String> selectedIngredientIds = {};
//   final Map<String, double> ingredientQtyMap = {};

//   // the response doesn't say where the product is excluded, so these start empty
//   final Set<String> excludedBranchIds = {};
//   bool availableAtEveryBranch = true;
//   bool changeBranches = false; // edit mode only

//   String? nameError;
//   String? priceError;

//   bool get isEditing => widget.summary != null;

//   bool get showBranches => !isEditing || changeBranches;

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   Future.microtask(() {
//   //     ref.read(productViewModelProvider.notifier).loadFormData();
//   //   });
//   // }
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(_initPage);
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     descriptionController.dispose();
//     priceController.dispose();
//     super.dispose();
//   }

//   Future<void> _initPage() async {
//     final vm = ref.read(productViewModelProvider.notifier);

//     await vm.loadFormData();
//     if (!mounted) return;

//     if (widget.summary != null) {
//       await vm.getProductDetail(id: widget.summary!.id);

//       if (!mounted) return;

//       final product = ref.read(productViewModelProvider).response;

//       if (product != null) {
//         _initProductData(product);
//       }
//     }
//   }

//   void _initProductData(ProductResponse product) {
//     nameController.text = product.name;
//     descriptionController.text = product.description;
//     priceController.text = product.unitPrice.toString();

//     selectedTagIds.addAll(product.tagIds);
//     ingredientQtyMap.addAll(product.ingredientMap);
//     selectedIngredientIds.addAll(product.ingredientMap.keys);
//   }

//   void _listenToState() {
//     ref.listen(productViewModelProvider, (previous, next) {
//       if (next.submitStatus == ProductSubmitStatus.success &&
//           previous?.submitStatus != ProductSubmitStatus.success) {
//         context.pop(true); // tell the list page to reload
//       }
//       if (next.errorMessage != null &&
//           next.errorMessage != previous?.errorMessage) {
//         AppToast.error(context, next.errorMessage!);
//       }
//       if (next.formDataErrorMessage != null &&
//           next.formDataErrorMessage != previous?.formDataErrorMessage) {
//         AppToast.error(context, next.formDataErrorMessage!);
//       }
//     });
//   }

//   bool _validate() {
//     final price = Decimal.tryParse(priceController.text.trim());

//     setState(() {
//       nameError = nameController.text.trim().isEmpty
//           ? 'Name is required'
//           : null;
//       priceError = (price == null || price <= Decimal.zero)
//           ? 'Enter a price above 0'
//           : null;
//     });

//     return nameError == null && priceError == null;
//   }

//   void _submit() {
//     if (!_validate()) return;

//     final name = nameController.text.trim();
//     final description = descriptionController.text.trim();
//     final price = Decimal.parse(priceController.text.trim());
//     final vm = ref.read(productViewModelProvider.notifier);

//     if (isEditing) {
//       vm.updateProduct(
//         id: widget.summary!.id,
//         name: name,
//         description: description,
//         unitPrice: price,
//         tagIds: selectedTagIds,
//         ingredientMap: ingredientQtyMap,
//         // null = "don't touch the branch rows"
//         availableAtEveryBranch: showBranches ? availableAtEveryBranch : null,
//         excludedBranchIds: showBranches && !availableAtEveryBranch
//             ? excludedBranchIds
//             : null,
//       );
//     } else {
//       vm.createProduct(
//         name: name,
//         description: description,
//         unitPrice: price,
//         tagIds: selectedTagIds,
//         ingredientMap: ingredientQtyMap,
//         availableAtEveryBranch: availableAtEveryBranch,
//         excludedBranchIds: availableAtEveryBranch ? {} : excludedBranchIds,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(productViewModelProvider);
//     _listenToState();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(isEditing ? 'Edit product' : 'Create product'),
//       ),
//       body: _buildBody(state),
//       bottomNavigationBar:
//           state.formLoadStatus == FormLoadStatus.success &&
//               (!isEditing ||
//                   state.productLoadStatus == ProductInfoLoadStatus.success)
//           ? SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: AppButton(
//                   label: isEditing ? 'Save changes' : 'Create product',
//                   isLoading:
//                       state.submitStatus == ProductSubmitStatus.submitting,
//                   onPressed: _submit,
//                 ),
//               ),
//             )
//           : null,
//     );
//   }

//   Widget _buildBody(ProductState state) {
//     switch (state.formLoadStatus) {
//       case FormLoadStatus.initial:
//       case FormLoadStatus.loading:
//         return const Center(child: CircularProgressIndicator());

//       case FormLoadStatus.failure:
//         return Center(
//           child: AppButton(
//             label: 'Retry',
//             onPressed: () =>
//                 ref.read(productViewModelProvider.notifier).loadFormData(),
//           ),
//         );

//       case FormLoadStatus.success:
//         return _buildProductForm(state);
//     }
//   }

//   Widget _buildProductForm(ProductState state) {
//     final selectedIngredients = state.ingredients
//         .where((i) => selectedIngredientIds.contains(i.id))
//         .toList();

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         spacing: 16,
//         children: [
//           AppTextField(
//             label: 'Name',
//             controller: nameController,
//             errorText: nameError,
//           ),
//           AppTextField(label: 'Description', controller: descriptionController),
//           AppTextField(
//             label: 'Unit price',
//             controller: priceController,
//             errorText: priceError,
//             keyboardType: const TextInputType.numberWithOptions(decimal: true),
//           ),

//           AppMultiSelect(
//             title: 'Tags',
//             items: state.tags,
//             selectedIds: selectedTagIds,
//             idOf: (t) => t.id,
//             labelOf: (t) => t.name,
//             onChanged: (ids) => setState(
//               () => selectedTagIds
//                 ..clear()
//                 ..addAll(ids),
//             ),
//           ),

//           AppMultiSelect(
//             title: 'Ingredients',
//             items: state.ingredients,
//             selectedIds: selectedIngredientIds,
//             idOf: (i) => i.id,
//             labelOf: (i) => i.name,
//             onChanged: (ids) => setState(() {
//               selectedIngredientIds
//                 ..clear()
//                 ..addAll(ids);
//               // newly selected ingredients start at quantity 1
//               for (final id in ids) {
//                 ingredientQtyMap.putIfAbsent(id, () => 1);
//               }
//               // deselected ones lose their quantity
//               ingredientQtyMap.removeWhere((id, _) => !ids.contains(id));
//             }),
//           ),

//           AppEditableTable<IngredientDto>(
//             title: 'Selected ingredients',
//             items: selectedIngredients,
//             idOf: (i) => i.id,
//             columnTitles: const ['Ingredient', 'Quantity'],
//             columns: [
//               (i) => Text(i.name),
//               (i) => AppTextField(
//                 label: 'Quantity',
//                 dense: true,
//                 initialValue: (ingredientQtyMap[i.id] ?? 1).toString(),
//                 keyboardType: TextInputType.number,
//                 textAlign: TextAlign.center,
//                 onChanged: (v) {
//                   final q = double.tryParse(v);
//                   if (q != null && q > 0) ingredientQtyMap[i.id] = q;
//                 },
//               ),
//             ],
//             onRemove: (i) => setState(() {
//               selectedIngredientIds.remove(i.id);
//               ingredientQtyMap.remove(i.id);
//             }),
//           ),

//           if (isEditing)
//             AppSwitchTile(
//               title: 'Change branch availability',
//               subtitle: 'Leave off to keep the current availability',
//               value: changeBranches,
//               onChanged: (v) => setState(() => changeBranches = v),
//             ),

//           if (showBranches) ...[
//             AppSwitchTile(
//               title: 'Available at every branch',
//               value: availableAtEveryBranch,
//               onChanged: (v) => setState(() {
//                 availableAtEveryBranch = v;
//                 if (v) excludedBranchIds.clear(); // no stale exclusions
//               }),
//             ),
//             if (!availableAtEveryBranch)
//               AppMultiSelect(
//                 title: 'Excluded branches',
//                 items: state.branches,
//                 selectedIds: excludedBranchIds,
//                 idOf: (b) => b.id,
//                 labelOf: (b) => b.name,
//                 onChanged: (ids) => setState(
//                   () => excludedBranchIds
//                     ..clear()
//                     ..addAll(ids),
//                 ),
//               ),
//           ],
//         ],
//       ),
//     );
//   }
// }
