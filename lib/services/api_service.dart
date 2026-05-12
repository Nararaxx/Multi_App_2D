import 'dart:convert';

import 'package:base_2d3d_kit/models/live_data_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:base_2d3d_kit/core/network/dio_provider.dart';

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

  // ApiService.dart ထဲမှာ ထည့်ရန်
  Stream<LiveDataModel> getLiveStream(String path) async* {
    try {
      final response = await _dio.get(
        path,
        options: Options(
          responseType: ResponseType.stream,
          headers: {'Accept': 'text/event-stream', 'Cache-Control': 'no-cache'},
        ),
      );

      // response.data.stream ကို Stream<List<int>> အဖြစ် cast လုပ်ပေးဖို့ လိုပါတယ်
      final Stream<List<int>> unit8Stream = response.data.stream
          .cast<List<int>>();

      yield* unit8Stream
          .transform(utf8.decoder) // အခု ဒီနေရာမှာ error မတက်တော့ပါဘူး
          .transform(const LineSplitter())
          .where((line) => line.startsWith('data:'))
          .map((line) {
            final dataString = line.substring(5).trim();
            final decoded = jsonDecode(dataString);
            return LiveDataModel.fromJson(decoded);
          });
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // error handling
  String _handleError(DioException e) {
    String message = "";
    if (e.response != null) {
      final responseData = e.response?.data;
      if (responseData is Map<String, dynamic>) {
        message = responseData['message'] ?? "Unknown server error";
      } else {
        message = "Error: ${e.response?.statusCode}";
      }
    } else {
      message = "No internet connection.";
    }

    throw message;
  }
}

final apiServiceProvider = Provider((ref) => ApiService(ref.read(dioProvider)));
