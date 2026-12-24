import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/request/update_tag_request.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/tag_response.dart';
import 'package:restaurant_app_fe/feature/product/enum/product_enum.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/tag_list_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_model/tag_list_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_form_dialog.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_paginate.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

const double _kPagePadding = 16;
const double _kActionWidth = 40;

class TagManagementPage extends ConsumerStatefulWidget {
  const TagManagementPage({super.key});
  @override
  ConsumerState<TagManagementPage> createState() => _TagManagementPageState();
}

class _TagManagementPageState extends ConsumerState<TagManagementPage> {
  final _searchController = TextEditingController();

  // the applied search; paging and retry reuse it, not half-typed input
  String? _searchName;

  // kept here because state.page only moves once a request succeeds
  int _requestedPage = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => _load(1));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load(int page) async {
    if (!mounted) return;

    _requestedPage = page;
    await ref
        .read(tagListViewModelProvider.notifier)
        .getTagList(searchName: _searchName, page: page);
  }

  void _search() {
    final name = _searchController.text.trim();
    _searchName = name.isEmpty ? null : name;
    _load(1);
  }

  Future<void> _openTagForm({TagResponse? tag}) async {
    final saved = await AppDialog.show<bool>(
      context: context,
      builder: (_) => TagFormDialog(tag: tag),
    );

    if (saved == true) await _load(_requestedPage);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tagListViewModelProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(
        title: l10n.manage_tags,
        leading: const AppBackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Tooltip(
              message: l10n.tag_create_title,
              child: ShadIconButton(
                icon: const Icon(LucideIcons.plus),
                onPressed: _openTagForm,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(_kPagePadding),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: AppInputField(
                    controller: _searchController,
                    placeholder: l10n.filter_search_name,
                    onSubmitted: (_) => _search(),
                  ),
                ),
                Tooltip(
                  message: l10n.filter_search,
                  child: ShadIconButton.outline(
                    icon: const Icon(LucideIcons.search, size: 16),
                    onPressed: _search,
                  ),
                ),
              ],
            ),
          ),
          // only the list is blocked while loading, the search stays usable
          Expanded(
            child: AppLoadingOverlay(
              isLoading: state.status == TagListLoadStatus.loading,
              child: SizedBox.expand(child: _buildBody(state)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: AppPaginate(
          currentPage: state.page,
          totalPage: state.totalPage,
          enabled: state.status == TagListLoadStatus.success,
          onPageChanged: _load,
        ),
      ),
    );
  }

  Widget _buildBody(TagListState state) {
    switch (state.status) {
      case TagListLoadStatus.loading:
      case TagListLoadStatus.success:
        return _TagList(
          tags: state.tags,
          isLoading: state.status == TagListLoadStatus.loading,
          onRefresh: () => _load(state.page),
          onEdit: (tag) => _openTagForm(tag: tag),
        );

      case TagListLoadStatus.failure:
        return Center(
          child: AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => _load(_requestedPage),
            child: Text(context.l10n.retry),
          ),
        );

      case TagListLoadStatus.initial:
        return const SizedBox.shrink();
    }
  }
}

class _TagList extends StatelessWidget {
  const _TagList({
    required this.tags,
    required this.isLoading,
    required this.onRefresh,
    required this.onEdit,
  });

  final List<TagResponse> tags;
  final bool isLoading;
  final RefreshCallback onRefresh;
  final ValueChanged<TagResponse> onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (tags.isNotEmpty) const _TagListHeader(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.separated(
              // an empty list stays scrollable, so pull-to-refresh works
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: _kPagePadding,
                vertical: 8,
              ),
              itemCount: tags.isEmpty ? 1 : tags.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                if (tags.isNotEmpty) {
                  final tag = tags[index];
                  return _TagRow(
                    key: ValueKey(tag.id),
                    tag: tag,
                    onEdit: () => onEdit(tag),
                  );
                }
                // nothing to report until the response is in
                if (isLoading) return const SizedBox.shrink();
                return Center(child: Text(context.l10n.noDataAvailable));
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Column labels, lined up with [_TagRow].
class _TagListHeader extends StatelessWidget {
  const _TagListHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = ShadTheme.of(context).textTheme.muted;

    return Padding(
      // the row's own padding (16) and border (1) on top of the page padding
      padding: const EdgeInsets.symmetric(horizontal: _kPagePadding + 17),
      child: Row(
        children: [
          Expanded(child: Text(l10n.name, style: style)),
          SizedBox(
            width: _kActionWidth,
            child: Text(
              l10n.action,
              style: style,
              textAlign: TextAlign.center,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _TagRow extends StatelessWidget {
  const _TagRow({super.key, required this.tag, required this.onEdit});

  final TagResponse tag;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = ShadTheme.of(context);

    // different shapes, so the state doesn't rely on color alone
    final (icon, color, status) = switch (tag.status) {
      TagStatus.ACTIVE => (
        LucideIcons.circleCheck,
        theme.colorScheme.positive,
        l10n.active2,
      ),
      TagStatus.INACTIVE => (
        LucideIcons.circleOff,
        theme.colorScheme.mutedForeground,
        l10n.inactive2,
      ),
    };

    return ShadItem.outline(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Flexible(
            child: Text(
              tag.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Tooltip(
            message: status,
            child: Icon(icon, size: 16, color: color),
          ),
        ],
      ),
      actions: SizedBox(
        width: _kActionWidth,
        child: Tooltip(
          message: l10n.edit,
          child: ShadIconButton.ghost(
            icon: const Icon(LucideIcons.pencil, size: 16),
            onPressed: onEdit,
          ),
        ),
      ),
    );
  }
}
