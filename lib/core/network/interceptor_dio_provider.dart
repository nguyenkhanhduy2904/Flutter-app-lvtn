import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/network/auth_interceptor.dart';
import 'package:restaurant_app_fe/core/storage/token_storage.dart';
import 'package:restaurant_app_fe/feature/auth/data/repo/auth_repository.dart';

const String localUrl = "http://192.168.1.51:8080/api/v1";
const String emulatorUrl = "http://10.0.2.2:8080/api/v1";
const String onlineUrl = "https://restaurant-v5-be-4.onrender.com/api/v1";

final interceptorDioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: onlineUrl,
      connectTimeout: Duration(seconds: 60),
      receiveTimeout: Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
    ),
  );
  dio.interceptors.add(
    AuthInterceptor(
      tokenStorage: ref.read(tokenStorageProvider),
      apiDio: dio,
      authRepository: ref.read(authRepositoryProvider),
    ),
  );
  dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestHeader: false,
      requestBody: false,
      responseBody: true,
    ),
  );
  return dio;
});
