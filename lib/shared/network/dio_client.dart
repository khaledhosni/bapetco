import 'dart:io';

import 'package:badr_final_project/shared/network/session_manager.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

Dio getDioClient() {
  final dio = Dio();
  final sessionManager = SessionManager();

  (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
    final client = HttpClient();
    client.badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
    return client;
  };

  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await sessionManager.getToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      return handler.next(options);
    },
  ));

  return dio;
}
