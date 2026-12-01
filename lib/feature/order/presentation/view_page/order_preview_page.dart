import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/presentation/state/order_preview_state.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_model/order_preview_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_loading_overlay.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class OrderPreviewPage extends ConsumerStatefulWidget {
  const OrderPreviewPage({super.key, required this.initialRequest});

  final OrderPreviewRequest initialRequest;

  @override
  ConsumerState<OrderPreviewPage> createState() => _OrderPreviewPageState();
}

class _OrderPreviewPageState extends ConsumerState<OrderPreviewPage> {
  String _vnd(Decimal? v) => v == null
      ? '—'
      : '${NumberFormat.decimalPattern('vi').format(v.toDouble())}đ';

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(orderPreviewViewModelProvider.notifier)
          .previewOrder(widget.initialRequest),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orderPreviewViewModelProvider);
    final vm = ref.read(orderPreviewViewModelProvider.notifier);
    final response = state.response;
    final isLoading = state.loadStatus == OrderPreviewLoadStatus.loading;
    final canPlaceOrder =
        state.loadStatus == OrderPreviewLoadStatus.success &&
        (response?.readyToPlaceOrder ?? false);

    return Scaffold(
      appBar: AppAppBar(title: "Preview", leading: AppBackButton()),
      body: _buildBody(state, vm, isLoading),
      bottomNavigationBar: _placeOrderBar(
        canPlaceOrder,
        state.response?.total,
        _hint(state),
      ),
    );
  }

  

  Widget _placeOrderBar(bool isReady, Decimal? total, String? hintText) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // left: takes all the remaining width, so long text wraps instead of overflowing
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isReady ? 'Total' : 'Estimate',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(
                    _vnd(total),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (!isReady && hintText != null)
                    Text(
                      hintText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // right: the button
            AppButton(
              onPressed: () {}, // TODO: place order
              variant: AppButtonVariant.primary,
              enable: isReady,
              child: const Text('Place order'),
            ),
          ],
        ),
      ),
    );
  }

  String? _hint(OrderPreviewState state) {
    final response = state.response;
    if (response == null ||
        state.loadStatus != OrderPreviewLoadStatus.success) {
      return null;
    }
    if (response.readyToPlaceOrder) {
      return null;
    }
    if (response.items.any((i) => !i.valid)) {
      return "Remove or fix the highlighted line";
    }
    //TODO: other hint
  }

  Widget _buildBody(
    OrderPreviewState state,
    OrderPreviewViewModel vm,
    bool isLoading,
  ) {
    final response = state.response;

    if (response == null) {
      if (state.loadStatus == OrderPreviewLoadStatus.failure) {
        return const Text("Error loading preview order");
      }

      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(16),

      children: [
        for (final line in response!.items)
          if (line.valid)
            ShadItem.outline(
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: Row(
                children: [
                  for (final opt in line.optionItemNames)
                    ShadBadge(child: Text(opt ?? "")),
                  Text(line.sizeName),
                ],
              ),
              actions: Text(_vnd(response.total)),
            )
          else
            ShadItem.muted(
              backgroundColor: Colors.red,
              media: ShadItemMedia.image(src: line.thumbnailUrl),
              title: Text(line.productName),
              description: Row(
                children: [
                  for (final opt in line.optionItemNames)
                    ShadBadge(child: Text(opt ?? "")),
                  Text(line.sizeName),
                ],
              ),
              actions: IconButton(
                onPressed: () => vm.removeLine(line.lineId),
                icon: Icon(Icons.delete),
              ),
            ),
      ],
    );
  }
}
