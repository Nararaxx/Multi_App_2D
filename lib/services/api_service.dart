import 'package:billion_mobile/core/network/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  Future<Response> get(String path) async {
    try {
      return await _dio.get(path);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Centralized Error Handling
  String _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout. Please check your internet.";
      case DioExceptionType.badResponse:
        return "Server error: ${e.response?.statusCode}";
      default:
        return "Something went wrong. Please try again.";
    }
  }
}

final apiServiceProvider = Provider((ref) => ApiService(ref.read(dioProvider)));