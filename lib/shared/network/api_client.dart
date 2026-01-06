import 'package:dio/dio.dart';

import 'api_endpoints.dart';

/// Wrapper around Dio to provide simple HTTP methods with default configuration.
class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiEndpoints.baseUrl,
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 15),
                headers: {'Content-Type': 'application/json'},
              ),
            );

  final Dio _dio;

  /// Performs a GET request to the [path] with optional query parameters.
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? query,
  }) {
    return _dio.get<T>(path, queryParameters: query);
  }

  /// Performs a POST request to the [path] with optional body [data].
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
  }) {
    return _dio.post<T>(path, data: data);
  }

  /// Performs a PUT request to the [path] with optional body [data].
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
  }) {
    return _dio.put<T>(path, data: data);
  }

  /// Performs a DELETE request to the [path].
  Future<Response<T>> delete<T>(String path) {
    return _dio.delete<T>(path);
  }
}