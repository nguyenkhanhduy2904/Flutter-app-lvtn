import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'track_asia_api.g.dart';

@RestApi()
abstract class TrackAsiaApi {
  factory TrackAsiaApi(Dio dio, {String? baseUrl}) = _TrackAsiaApi;

  @GET('/api/v1/autocomplete')
  Future<dynamic> autocomplete(
    @Query('text') String query,
    @Query('key') String apiKey,
    @Query('lang') String language,
    @Query('size') int size,
    @Query('new_admin') bool newAdmin,
  );
}
