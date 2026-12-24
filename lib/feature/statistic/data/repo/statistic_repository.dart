import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/interceptor_dio_provider.dart';
import 'package:restaurant_app_fe/feature/statistic/data/api/statistic_api.dart';
import 'package:restaurant_app_fe/feature/statistic/data/dto/response/statistic_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';

// Uses the authenticated Dio: these are admin figures, so the token is sent.
final statisticRepositoryProvider = Provider<StatisticRepository>((ref) {
  return StatisticRepository(StatisticApi(ref.watch(interceptorDioProvider)));
});

class StatisticRepository {
  StatisticRepository(this._statisticApi);

  final StatisticApi _statisticApi;

  /// Takes local or UTC times and sends them to the server as UTC.
  Future<ApiResponse<StatisticResponse>> getStatisticInfo({
    required DateTime from,
    required DateTime to,
  }) {
    return _statisticApi.getStatisticInfo(
      from.toUtc().toIso8601String(),
      to.toUtc().toIso8601String(),
    );
  }
}
