import 'package:dio/dio.dart';
import 'package:restaurant_app_fe/feature/statistic/data/dto/response/statistic_response.dart';
import 'package:restaurant_app_fe/share/api_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'statistic_api.g.dart';

@RestApi()
abstract class StatisticApi {
  factory StatisticApi(Dio dio, {String baseUrl}) = _StatisticApi;

  /// [from] and [to] are both required ISO-8601 UTC instants, for example
  /// `2026-11-23T17:00:00.000Z`.
  @GET('/statistic/statistic-info')
  Future<ApiResponse<StatisticResponse>> getStatisticInfo(
    @Query('from') String from,
    @Query('to') String to,
  );
}
