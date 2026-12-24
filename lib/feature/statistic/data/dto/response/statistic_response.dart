import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/share/converter/decimal_converter.dart';

part 'statistic_response.freezed.dart';

part 'statistic_response.g.dart';

/// Body of `GET /statistic/statistic-info`, mirrors the backend
/// `StatisticResponse` record. All numbers cover the requested time range.
@freezed
abstract class StatisticResponse with _$StatisticResponse {
  const factory StatisticResponse({
    /// Sum of the final price of completed orders.
    @DecimalConverter() required Decimal totalRevenue,

    /// Total item quantity in completed orders (not distinct products).
    required int totalProductSold,

    /// Up to 5 products, best seller first. Sold quantity is not returned.
    @Default([]) List<ProductSummaryResponse> topProducts,

    /// Number of cancelled orders.
    required int cancelledOrder,

    /// Number of completed orders.
    required int completedOrder,

    /// Branch with the highest revenue, null when nothing was completed.
    BranchInfoResponse? bestBranch,
  }) = _StatisticResponse;

  factory StatisticResponse.fromJson(Map<String, dynamic> json) =>
      _$StatisticResponseFromJson(json);
}
