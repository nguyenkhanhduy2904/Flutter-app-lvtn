import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_form_dialog.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/product_list_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';

class TagManagementPage extends ConsumerStatefulWidget {
  const TagManagementPage({super.key});
  @override
  ConsumerState<TagManagementPage> createState() => _TagManagementPageState();
}

class _TagManagementPageState extends ConsumerState<TagManagementPage> {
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

    return Scaffold(
      appBar: AppAppBar(title: "Tag Management Page", leading: AppBackButton()),
      body: AppLoadingOverlay(
        isLoading: state.status == TagListLoadStatus.loading,
        child: Column(
          children: [
            AppButton(
              variant: AppButtonVariant.primary,
              onPressed: () => _openTagForm(),
              child: Text("Create new tag"),
            ),

            Expanded(child: _buildBody(state)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(TagListState state) {
    // final hasData = state.tags.isNotEmpty;

    switch (state.status) {
      case TagListLoadStatus.loading:
      case TagListLoadStatus.success:
        return _buildTagList(state);
      case TagListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => {
              ref
                  .read(tagListViewModelProvider.notifier)
                  .getTagList(searchName: state.searchName, page: state.page),
            },
            child: Text("Retry"),
          ),
        );

      case TagListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTagList(TagListState state) {
    final columns = [
      AppTableColumn<TagResponse>(
        title: "Name",
        builder: (tag) => Text(tag.name),
      ),
      AppTableColumn<TagResponse>(
        title: "Status",
        builder: (tag) => Text(tag.status.toString()),
      ),
      AppTableColumn<TagResponse>(
        title: "Action",
        builder: (tag) => AppButton(
          onPressed: () => _openTagForm(tag: tag),
          variant: AppButtonVariant.ghost,
          child: Text("Edit"),
        ),
      ),
    ];

    return AppTable(items: state.tags, columns: columns);
  }

  Future<void> _openTagForm({TagResponse? tag}) async {
    final result = await AppDialog.show<bool>(
      context: context,
      builder: (_) => TagFormDialog(tag: tag),
    );

    if (!mounted) return;

    if (result == true) {
      final state = ref.read(tagListViewModelProvider);

      await ref
          .read(tagListViewModelProvider.notifier)
          .getTagList(searchName: state.searchName, page: state.page);
    }
  }
}
