import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:billion_mobile/core/network/dio_provider.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  // GET Method
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // POST Method
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // PUT Method (Update)
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE Method
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Error Handling
  String _handleError(DioException e) {
    if (e.response != null) {
      // Server က response ပြန်ပေးတဲ့ error (e.g. 400, 401, 404, 500)
      final statusCode = e.response?.statusCode;
      final message = e.response?.data['message'] ?? "Unknown server error";

      switch (statusCode) {
        case 400:
          return "Bad Request: $message";
        case 401:
          return "Unauthorized. Please login again.";
        case 403:
          return "Forbidden: You don't have permission.";
        case 404:
          return "Resource not found.";
        case 500:
          return "Internal Server Error. Try again later.";
        default:
          return "Error: $statusCode - $message";
      }
    }

    // Network သို့မဟုတ် အခြား error များ
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout. Check your internet.";
      case DioExceptionType.sendTimeout:
        return "Send timeout in association with server.";
      case DioExceptionType.receiveTimeout:
        return "Receive timeout in connection with server.";
      case DioExceptionType.cancel:
        return "Request to server was cancelled.";
      case DioExceptionType.connectionError:
        return "No internet connection.";
      default:
        return "Something went wrong. Please try again.";
    }
  }
}

final apiServiceProvider = Provider((ref) => ApiService(ref.read(dioProvider)));
