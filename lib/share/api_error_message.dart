import 'package:dio/dio.dart';

/// The `message` field of a failed backend response, if there is one.
String? apiErrorMessage(Object error) {
  if (error is! DioException) return null;
  final data = error.response?.data;
  return data is Map ? data['message'] as String? : null;
}
