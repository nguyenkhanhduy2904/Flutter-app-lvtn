import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/config/track_asia_config.dart';

final trackAsiaDioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: TrackAsiaConfig.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      contentType: Headers.jsonContentType,
    ),
  );
});
