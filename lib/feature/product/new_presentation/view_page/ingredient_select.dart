import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/ingredient/data/dto/response/ingredient_dto.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/state/ingredient_list_state.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_model/ingredient_picker_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/select_footer.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';

/// Searchable single ingredient dropdown with "load more".
class IngredientSelect extends ConsumerStatefulWidget {
  const IngredientSelect({
    super.key,
    this.id,
    required this.selectedId,
    required this.selectedName,
    required this.excludedIds,
    required this.onChanged,
    this.validator,
  });

  final String? id;

  /// '' when nothing is chosen yet.
  final String selectedId;

  /// Kept by the caller, so a search that hides the choice keeps its label.
  final String selectedName;

  /// Already used elsewhere, so not offered.
  final Set<String> excludedIds;
  final ValueChanged<IngredientDto> onChanged;
  final FormFieldValidator<String>? validator;

  @override
  ConsumerState<IngredientSelect> createState() => _IngredientSelectState();
}

class _IngredientSelectState extends ConsumerState<IngredientSelect> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      // several rows can mount at once; one request is enough
      final status = ref.read(ingredientPickerViewModelProvider).status;
      if (status == IngredientListLoadStatus.loading) return;
      ref.read(ingredientPickerViewModelProvider.notifier).getIngredients();
    });
  }

  void _onSearch(String value) {
    final search = value.trim().isEmpty ? null : value.trim();
    final state = ref.read(ingredientPickerViewModelProvider);

    // the dropdown also reports '' on close; reloading then would throw away
    // the pages added by "load more"
    if (search == state.searchName) return;

    ref
        .read(ingredientPickerViewModelProvider.notifier)
        .getIngredients(searchName: search);
  }

  void _onChanged(String? id) {
    for (final i in ref.read(ingredientPickerViewModelProvider).ingredients) {
      if (i.id == id) return widget.onChanged(i);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // watched for as long as the field is shown, which keeps the provider alive
    final state = ref.watch(ingredientPickerViewModelProvider);
    final vm = ref.read(ingredientPickerViewModelProvider.notifier);
    final selectedId = widget.selectedId;
    final available = [
      for (final i in state.ingredients)
        if (!widget.excludedIds.contains(i.id)) i,
    ];
    final isEmpty =
        state.status == IngredientListLoadStatus.success &&
        state.searchName == null &&
        state.ingredients.isEmpty;

    return AppSingleSelect<String>(
      id: widget.id,
      placeholder: l10n.ingredient,
      initialValue: selectedId.isEmpty ? null : selectedId,
      validator: widget.validator,
      onChanged: _onChanged,
      onSearch: _onSearch,
      options: [
        for (final i in available) AppSelectOption(value: i.id, label: i.name),
        if (selectedId.isNotEmpty && !available.any((i) => i.id == selectedId))
          AppSelectOption(value: selectedId, label: widget.selectedName),
      ],
      footer: SelectFooter(
        isLoading:
            state.status == IngredientListLoadStatus.loading ||
            state.loadMoreStatus == IngredientListLoadStatus.loading,
        hasFailed: state.status == IngredientListLoadStatus.failure,
        hasMore: state.hasMore,
        loadMoreFailed:
            state.loadMoreStatus == IngredientListLoadStatus.failure,
        loadMoreFailedText: l10n.create_more_ingredients_failed,
        onRetry: () => vm.getIngredients(searchName: state.searchName),
        onLoadMore: vm.loadMore,
        emptyText: isEmpty ? l10n.create_no_ingredients : null,
      ),
    );
  }
}
