import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Singleton DIO client with base configuration and logging.
class DioClient {
  DioClient._() : dio = _buildDio();

  static final DioClient instance = DioClient._();

  final Dio dio;

  static Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(
      LogInterceptor(requestBody: false, responseBody: true),
    );

    return dio;
  }
}
