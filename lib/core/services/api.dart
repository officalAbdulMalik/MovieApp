import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:tentwenty_task/core/services/api_response_model.dart';


class DioApiService {
  static final DioApiService _instance = DioApiService._internal();
  late Dio _dio;

  factory DioApiService() {
    return _instance;
  }

  DioApiService._internal() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          'Connection': 'keep-alive',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
    ));
  }

 

  /// ---------------- AUTHORIZED GET API ----------------
  Future<ApiResponse> getRequest(
    String url,
    String token, {
    int timeoutSeconds = 10,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio
          .get(
            url,
            queryParameters: queryParameters,
            options: Options(
              headers: {'Authorization': 'Bearer $token'},
            ),
          )
          .timeout(Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200) {
        return ApiResponse.success(response.data, statusCode: response.statusCode);
      }

      final errorMsg = response.data is Map ? response.data['msg'] ?? 'An error occurred' : 'An error occurred';
      return ApiResponse.error(
        errorMsg,
        statusCode: response.statusCode,
        errorType: _getErrorTypeFromStatusCode(response.statusCode),
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } on TimeoutException {
      return ApiResponse.error(
        'Request timed out',
        errorType: ApiErrorType.timeout,
      );
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: $e',
        errorType: ApiErrorType.unknown,
      );
    }
  }

  /// ---------------- AUTHORIZED POST API WITH BODY ----------------
  Future<ApiResponse> postRequest(
    String url,
    Map<String, dynamic> data,
    String token, {
    int timeoutSeconds = 10,
  }) async {
    try {
      final response = await _dio
          .post(
            url,
            data: data,
            options: Options(
              headers: {
                "Content-Type": "application/json",
                "Authorization": "Bearer $token",
              },
            ),
          )
          .timeout(Duration(seconds: timeoutSeconds));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResponse.success(response.data, statusCode: response.statusCode);
      }

      final errorMsg = response.data is Map ? response.data['msg'] ?? 'An error occurred' : 'An error occurred';
      return ApiResponse.error(
        errorMsg,
        statusCode: response.statusCode,
        errorType: _getErrorTypeFromStatusCode(response.statusCode),
      );
    } on DioException catch (e) {
      return _handleDioException(e);
    } on TimeoutException {
      return ApiResponse.error(
        'Request timed out',
        errorType: ApiErrorType.timeout,
      );
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: $e',
        errorType: ApiErrorType.unknown,
      );
    }
  }


  /// ---------------- Handle Dio exceptions ----------------
  ApiResponse _handleDioException(DioException error) {
    if (error.type == DioExceptionType.connectionError || error.error is SocketException) {
      return ApiResponse.error(
        'No internet connection',
        errorType: ApiErrorType.network,
      );
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiResponse.error(
          'Connection timeout, please try again',
          errorType: ApiErrorType.timeout,
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = error.response?.data is Map 
            ? error.response?.data['msg'] ?? 'Server error occurred'
            : 'Server error occurred';
        return ApiResponse.error(
          message,
          statusCode: statusCode,
          errorType: _getErrorTypeFromStatusCode(statusCode),
        );

      case DioExceptionType.cancel:
        return ApiResponse.error(
          'Request was cancelled',
          errorType: ApiErrorType.unknown,
        );

      case DioExceptionType.connectionError:
        return ApiResponse.error(
          'No internet connection',
          errorType: ApiErrorType.network,
        );

      case DioExceptionType.badCertificate:
        return ApiResponse.error(
          'Certificate verification failed',
          errorType: ApiErrorType.unknown,
        );

      case DioExceptionType.unknown:
        return ApiResponse.error(
          'An unknown error occurred',
          errorType: ApiErrorType.unknown,
        );
    }
  }

  /// ---------------- Get error type from status code ----------------
  ApiErrorType _getErrorTypeFromStatusCode(int? statusCode) {
    if (statusCode == null) return ApiErrorType.unknown;

    if (statusCode >= 200 && statusCode < 300) {
      return ApiErrorType.unknown;
    } else if (statusCode == 400) {
      return ApiErrorType.badRequest;
    } else if (statusCode == 401 || statusCode == 403) {
      return ApiErrorType.unauthorized;
    } else if (statusCode == 404) {
      return ApiErrorType.notFound;
    } else if (statusCode >= 500) {
      return ApiErrorType.server;
    }

    return ApiErrorType.unknown;
  }


  /// ---------------- Get Dio instance (for custom operations) ----------------
  Dio get dio => _dio;
}