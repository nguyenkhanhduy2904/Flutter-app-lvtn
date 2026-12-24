import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class AppMultipleSelect<T> extends StatefulWidget {
  const AppMultipleSelect({
    super.key,
    this.id,
    required this.label,
    this.placeholder = "Select options",
    required this.options,
    this.initialValue,
    required this.selectedValues,
    this.onChanged,
    this.onSearch,
    this.onLoadMore,
    this.isLoading = false,
    this.isSearching = false,
    this.hasMore = false,
    this.footer,
  });

  final String? id;
  final String label;
  final String placeholder;
  final List<AppSelectOption<T>> options;
  final Set<T>? initialValue;

  final Set<T> selectedValues;

  final ValueChanged<Set<T>>? onChanged;
  final ValueChanged<String>? onSearch;
  final VoidCallback? onLoadMore;

  final bool isLoading;
  final bool isSearching;
  final bool hasMore;

  /// Stays below the options while they scroll.
  final Widget? footer;

  @override
  State<AppMultipleSelect<T>> createState() => _AppMultipleSelectState<T>();
}

class _AppMultipleSelectState<T> extends State<AppMultipleSelect<T>> {
  late final ScrollController _scrollController;
  bool _loadRequested = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void didUpdateWidget(covariant AppMultipleSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isLoading && !widget.isLoading) {
      _loadRequested = false;
    }
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    if (widget.isLoading || !widget.hasMore) return;

    if (_loadRequested || widget.onLoadMore == null) return;

    final position = _scrollController.position;

    // Check whether the user is within 100 pixels of the bottom.
    if (position.maxScrollExtent - position.pixels <= 100) {
      _loadRequested = true;
      widget.onLoadMore?.call();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ShadSelectMultipleFormField<T>.withSearch(
      id: widget.id,
      label: Text(widget.label),
      placeholder: Text(widget.placeholder),
      initialValue: widget.initialValue,
      closeOnSelect: false,
      allowDeselection: true,
      scrollController: _scrollController,
      footer: widget.footer,
      onChanged: (values) {
        if (values != null) {
          widget.onChanged?.call(values);
        }
      },
      onSearchChanged: widget.onSearch ?? (value) {},
      searchPlaceholder: Text(context.l10n.search),

      options: [
        ...widget.options.map((option) {
          return ShadOption(value: option.value, child: Text(option.label));
        }),
        if (widget.isLoading)
          const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
      selectedOptionsBuilder: (context, values) {
        final labels = values
            .map((value) {
              final option = widget.options.where(
                (option) => option.value == value,
              );

              return option.isNotEmpty ? option.first.label : value.toString();
            })
            .join(', ');

        return Text(labels);
      },
    );
  }
}
