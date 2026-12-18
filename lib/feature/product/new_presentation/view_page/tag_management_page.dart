import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_form_dialog.dart';
import 'package:restaurant_app_fe/feature/product/presentation/vm/product_list_view_model.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';

import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class TagManagementPage extends ConsumerStatefulWidget {
  const TagManagementPage({super.key});
  @override
  ConsumerState<TagManagementPage> createState() => _TagManagementPageState();
}

class _TagManagementPageState extends ConsumerState<TagManagementPage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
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
    final vm = ref.read(tagListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_tags,
        leading: AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () => _openTagForm(),
              icon: Icon(LucideIcons.plus),
            ),
          ),
        ],
      ),
      body: AppLoadingOverlay(
        isLoading: state.status == TagListLoadStatus.loading,
        child: Column(children: [Expanded(child: _buildBody(state))]),
      ),
      bottomNavigationBar: SafeArea(child: _buildPaginate(vm, state)),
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
            child: Text(l10n.retry),
          ),
        );

      case TagListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTagList(TagListState state) {
    final columns = [
      AppTableColumn<TagResponse>(
        title: l10n.name,
        width: 200,
        builder: (tag) =>
            Text(tag.name, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      AppTableColumn<TagResponse>(
        title: l10n.status,
        builder: (tag) {
          final status = tag.status;

          final color = switch (status) {
            TagStatus.ACTIVE => Colors.green,
            TagStatus.INACTIVE => Colors.grey,
          };

          return Text(
            status.name,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          );
        },
      ),
      AppTableColumn<TagResponse>(
        title: l10n.action,
        builder: (tag) => IconButton(
          onPressed: () {
            _openTagForm(tag: tag);
          },
          icon: Icon(Icons.edit),
        ),
      ),
    ];

    return SizedBox(
      width: double.infinity,
      child: AppTable(items: state.tags, columns: columns),
    );
  }

  Widget _buildPaginate(TagListViewModel vm, TagListState state) {
    if (state.status != TagListLoadStatus.success) {
      return const SizedBox.shrink();
    }

    return AppPaginate(
      currentPage: state.page,
      totalPage: state.totalPage,
      onPageChanged: (page) {
        vm.getTagList(page: page);
      },
    );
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
