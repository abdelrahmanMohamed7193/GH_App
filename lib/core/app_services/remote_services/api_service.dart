import 'dart:io';

import 'package:aqarat/core/app_services/local_services/cache_token.dart';
import 'package:aqarat/core/router/app_routes.dart';
import 'package:aqarat/main.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'end_points.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options.baseUrl = EndPoints.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);

    // Bypass Bad SSL Certificate for testing servers
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    // Attach interceptors
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers["Accept"] = "application/json";

          if (CacheTokenManger.userToken != null &&
              CacheTokenManger.userToken!.isNotEmpty) {
            options.headers["Authorization"] =
                "Bearer ${CacheTokenManger.userToken}";
          }

          debugPrint("➡️ [REQUEST] ${options.method} ${options.uri}");
          debugPrint("Headers: ${options.headers}");
          debugPrint("Data: ${options.data}");
          debugPrint("Query: ${options.queryParameters}");

          return handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint(
            "✅ [RESPONSE] [${response.statusCode}] ${response.requestOptions.uri}",
          );
          debugPrint("Response Data: ${response.data}");
          return handler.next(response);
        },
        onError: (DioException error, handler) async {
          debugPrint("❌ [ERROR] ${error.message}");
          debugPrint("Request: ${error.requestOptions.uri}");
          if (error.response != null) {
            debugPrint("❌ [RESPONSE DATA] ${error.response?.data}");
          }

          // Handle 401 Unauthorized - Redirect to login
          if (error.response?.statusCode == 401) {
            await CacheTokenManger.clearUserToken();
            AqaratApp.navigatorKey.currentState?.pushNamedAndRemoveUntil(
              Routes.login,
              (route) => false,
            );
          }

          return handler.next(error);
        },
      ),
    );

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
  }

  Future<Response> postData({
    required String endPoint,
    dynamic data,
    Map<String, dynamic>? query,
    bool isMultipart = false,
  }) async {
    if (isMultipart) {
      _dio.options.headers["Content-Type"] = "multipart/form-data";
    } else {
      _dio.options.headers["Content-Type"] = "application/json";
    }
    return await _dio.post(endPoint, data: data, queryParameters: query);
  }

  Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? query,
  }) async {
    return await _dio.get(endPoint, queryParameters: query);
  }

  Future<Response> putData({
    required String endPoint,
    dynamic data,
    Map<String, dynamic>? query,
  }) async {
    return await _dio.put(endPoint, data: data, queryParameters: query);
  }

  Future<Response> patchData({
    required String endPoint,
    dynamic data,
    Map<String, dynamic>? query,
  }) async {
    return await _dio.patch(endPoint, data: data, queryParameters: query);
  }

  Future<Response> deleteData({
    required String endPoint,
    dynamic data,
    Map<String, dynamic>? query,
  }) async {
    return await _dio.delete(endPoint, data: data, queryParameters: query);
  }
}
