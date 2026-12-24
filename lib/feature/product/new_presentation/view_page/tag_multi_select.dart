import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/select_footer.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_multiple_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';

/// Searchable tag dropdown with "load more".
class TagMultiSelect extends ConsumerStatefulWidget {
  const TagMultiSelect({
    super.key,
    this.id,
    required this.placeholder,
    required this.selected,
    required this.onChanged,
    this.emptyText,
  });

  final String? id;
  final String placeholder;

  /// Tag id to name. Names are kept so a tag search that hides a selected tag
  /// doesn't lose its label.
  final Map<String, String> selected;
  final ValueChanged<Map<String, String>> onChanged;

  /// Shown under the options when there are no tags at all.
  final String? emptyText;

  @override
  ConsumerState<TagMultiSelect> createState() => _TagMultiSelectState();
}

class _TagMultiSelectState extends ConsumerState<TagMultiSelect> {
  // the field only reads this once, to restore an earlier selection
  late final Set<String> _initialIds = widget.selected.keys.toSet();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) ref.read(tagListViewModelProvider.notifier).getTagList();
    });
  }

  void _onSearch(String value) {
    final search = value.trim().isEmpty ? null : value.trim();
    final state = ref.read(tagListViewModelProvider);

    // the dropdown also reports '' on close; reloading then would throw away
    // the pages added by "load more"
    if (search == state.searchName) return;

    ref.read(tagListViewModelProvider.notifier).getTagList(searchName: search);
  }

  void _onChanged(Set<String> ids) {
    final names = {
      for (final tag in ref.read(tagListViewModelProvider).tags)
        tag.id: tag.name,
    };

    widget.onChanged({
      for (final id in ids) id: names[id] ?? widget.selected[id] ?? id,
    });
  }

  @override
  Widget build(BuildContext context) {
    // watched for as long as the field is shown, which keeps the provider alive
    final tagState = ref.watch(tagListViewModelProvider);
    final loadedIds = {for (final tag in tagState.tags) tag.id};
    final vm = ref.read(tagListViewModelProvider.notifier);
    final isEmpty =
        tagState.status == TagListLoadStatus.success &&
        tagState.searchName == null &&
        tagState.tags.isEmpty;

    return AppMultipleSelect<String>(
      id: widget.id,
      label: context.l10n.tags,
      placeholder: widget.placeholder,
      initialValue: _initialIds,
      selectedValues: widget.selected.keys.toSet(),
      options: [
        for (final tag in tagState.tags)
          AppSelectOption(value: tag.id, label: tag.name),
        for (final entry in widget.selected.entries)
          if (!loadedIds.contains(entry.key))
            AppSelectOption(value: entry.key, label: entry.value),
      ],
      onSearch: _onSearch,
      onChanged: _onChanged,
      footer: SelectFooter(
        isLoading:
            tagState.status == TagListLoadStatus.loading ||
            tagState.loadMoreStatus == TagListLoadStatus.loading,
        hasFailed: tagState.status == TagListLoadStatus.failure,
        hasMore: tagState.hasMore,
        loadMoreFailed: tagState.loadMoreStatus == TagListLoadStatus.failure,
        loadMoreFailedText: context.l10n.home_more_tags_failed,
        onRetry: () => vm.getTagList(searchName: tagState.searchName),
        onLoadMore: vm.loadMoreTags,
        emptyText: isEmpty ? widget.emptyText : null,
      ),
    );
  }
}
