import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const String localUrl = "http://192.168.1.51:8080/api/v1";
const String emulatorUrl = "http://10.0.2.2:8080/api/v1";
const String onlineUrl = "https://restaurant-v5-be-2-p9z3.onrender.com/api/v1";
final plainDioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      baseUrl: emulatorUrl,
      connectTimeout: Duration(seconds: 60),
      receiveTimeout: Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      contentType: Headers.jsonContentType,
    ),
  );
});
