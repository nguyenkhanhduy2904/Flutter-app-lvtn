import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/presentation/state/tag_list_state.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/tag_form_dialog.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/tag_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/component/app_data_table.dart';
import 'package:restaurant_app_fe/share/ui/component/app_dialog.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class TagListPage extends ConsumerStatefulWidget {
  const TagListPage({super.key});

  @override
  ConsumerState<TagListPage> createState() => _TagListPageState();
}

class _TagListPageState extends ConsumerState<TagListPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(tagListViewModelProvider.notifier).getTagList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tagListViewModelProvider);

    return Scaffold(appBar: _buildAppBar(), body: _buildBody(state));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("Tag list page"));
  }

  Widget _buildBody(TagListState state) {
    final hasData = state.tags.isNotEmpty;

    switch (state.status) {
      case TagListLoadStatus.initial:
        return const Center(child: CircularProgressIndicator());

      case TagListLoadStatus.loading:
      // first load: spinner. Page change: keep the table, it shows its own overlay
        return hasData
            ? _buildTagList(state)
            : const Center(child: CircularProgressIndicator());

      case TagListLoadStatus.failure:
      // failed page change: keep showing the old rows
        return hasData
            ? _buildTagList(state)
            : Center(
          child: ElevatedButton(
            onPressed: () => ref
                .read(tagListViewModelProvider.notifier)
                .getTagList(name: state.searchName, page: state.page),
            child: const Text('Retry'),
          ),
        );

      case TagListLoadStatus.success:
        return _buildTagList(state);
    }
  }

  Widget _buildTagList(TagListState state) {
    return AppDataTable<TagResponse>(
      items: state.tags,
      columns: [
        AppDataColumn(title: 'Name', cell: (_, tag) => Text(tag.name)),
        AppDataColumn(
          title: '',
          width: 90,
          cell: (_, tag) => ShadButton.ghost(
            onPressed: () => _openTagDialog(tag),
            child: const Text('Edit'),
          ),
        ),
      ],
      page: state.page,
      pageSize: state.pageSize,
      totalItems: state.totalItems,
      onPageChanged: (p) => ref
          .read(tagListViewModelProvider.notifier)
          .getTagList(name: state.searchName, page: p),
      isLoading: state.status == TagListLoadStatus.loading,
    );
  }

  Future<void> _openTagDialog([TagResponse? tag]) async {
    final saved = await showAppDialog<bool>(
      context: context,
      barrierDismissible: false, // don't close by tapping outside while saving
      builder: (_) => TagFormDialog(tag: tag),
    );

    if (saved == true) {
      final s = ref.read(tagListViewModelProvider);
      ref
          .read(tagListViewModelProvider.notifier)
          .getTagList(name: s.searchName, page: s.page); // stay on the same page
    }
  }
}
