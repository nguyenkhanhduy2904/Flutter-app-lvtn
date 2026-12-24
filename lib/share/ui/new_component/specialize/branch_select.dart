import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/state/branch_list_state.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/vm/branch_select_view_model.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/select_footer.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';

/// Searchable dropdown of active branches with "load more".
class BranchSelect extends ConsumerStatefulWidget {
  const BranchSelect({
    super.key,
    required this.scope,
    required this.onChanged,
    this.id,
    this.label,
    this.placeholder,
    this.initialId,
    this.initialName,
    this.allLabel,
    this.validator,
  });

  /// Value of the [allLabel] option.
  static const allValue = '';

  /// Names this dropdown's own list and search.
  final String scope;
  final ValueChanged<String> onChanged;
  final String? id;
  final String? label;
  final String? placeholder;

  /// Selected at first. The name shows it even before its page is loaded.
  final String? initialId;
  final String? initialName;

  /// Adds a "no particular branch" option on top, selected at first.
  final String? allLabel;
  final FormFieldValidator<String>? validator;

  @override
  ConsumerState<BranchSelect> createState() => _BranchSelectState();
}

class _BranchSelectState extends ConsumerState<BranchSelect> {
  // kept with its name, so a search that hides it doesn't blank the field
  late String? _selectedId =
      widget.initialId ??
      (widget.allLabel != null ? BranchSelect.allValue : null);
  late String? _selectedName = widget.initialName;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(branchSelectViewModelProvider(widget.scope).notifier).load();
      }
    });
  }

  void _onSearch(String value) {
    final search = value.trim().isEmpty ? null : value.trim();
    final provider = branchSelectViewModelProvider(widget.scope);

    // the dropdown also reports '' on close; reloading then would throw away
    // the pages added by "load more"
    if (search == ref.read(provider).search) return;

    ref.read(provider.notifier).load(search: search);
  }

  void _onChanged(String? id) {
    if (id == null) return;

    final matches = ref
        .read(branchSelectViewModelProvider(widget.scope))
        .branches
        .where((b) => b.id == id);

    setState(() {
      _selectedId = id;
      if (matches.isNotEmpty) _selectedName = matches.first.name;
    });
    widget.onChanged(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = branchSelectViewModelProvider(widget.scope);
    // watched for as long as the field is shown, which keeps the provider alive
    final state = ref.watch(provider);
    final vm = ref.read(provider.notifier);

    final selectedId = _selectedId;
    final isListed = state.branches.any((b) => b.id == selectedId);
    final isEmpty =
        state.status == BranchListLoadStatus.success && state.branches.isEmpty;

    return AppSingleSelect<String>(
      id: widget.id,
      label: widget.label,
      placeholder: widget.placeholder ?? l10n.select_branch,
      initialValue: selectedId,
      validator: widget.validator,
      options: [
        if (widget.allLabel != null)
          AppSelectOption(
            value: BranchSelect.allValue,
            label: widget.allLabel!,
          ),
        for (final b in state.branches)
          AppSelectOption(value: b.id, label: b.name),
        if (selectedId != null &&
            selectedId != BranchSelect.allValue &&
            !isListed)
          AppSelectOption(value: selectedId, label: _selectedName ?? ''),
      ],
      onSearch: _onSearch,
      onChanged: _onChanged,
      footer: SelectFooter(
        isLoading:
            state.status == BranchListLoadStatus.loading ||
            state.loadMoreStatus == BranchListLoadStatus.loading,
        hasFailed: state.status == BranchListLoadStatus.failure,
        hasMore: state.hasMore,
        loadMoreFailed: state.loadMoreStatus == BranchListLoadStatus.failure,
        loadMoreFailedText: l10n.branch_load_more_failed,
        onRetry: () => vm.load(search: state.search),
        onLoadMore: vm.loadMore,
        emptyText: isEmpty ? l10n.noDataAvailable : null,
      ),
    );
  }
}
