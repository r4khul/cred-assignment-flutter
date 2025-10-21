import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import 'package:flutter/foundation.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  late final Dio _dio;

  void initialize() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ));
    }
  }

  Future<Response> get(String endpoint) async {
    try {
      final url = ApiConstants.getFullUrl(endpoint);
      if (kDebugMode) {
        print('Making request to: $url');
      }
      return await _dio.get(url);
    } on DioException catch (e) {
      if (kDebugMode) {
        print('DioException: ${e.type}');
        print('Message: ${e.message}');
        print('Response: ${e.response?.data}');
      }
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Connection timeout. Please check your internet connection.');
      case DioExceptionType.badResponse:
        return Exception('Server error: ${error.response?.statusCode}');
      case DioExceptionType.connectionError:
        return Exception('Connection error. Please check your internet connection.');
      case DioExceptionType.cancel:
        return Exception('Request cancelled');
      case DioExceptionType.badCertificate:
        return Exception('Certificate error');
      case DioExceptionType.unknown:
        if (error.message?.contains('XMLHttpRequest') ?? false) {
          return Exception('CORS error: The API does not allow requests from web browsers. Please use mobile or enable CORS on the server.');
        }
        return Exception('Network error: ${error.message}');
    }
  }
}
