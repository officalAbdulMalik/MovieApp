/// API Response wrapper class
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final int? statusCode;
  final ApiErrorType? errorType;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
    this.errorType,
  });

  factory ApiResponse.success(T data, {int? statusCode}) {
    return ApiResponse(
      success: true,
      data: data,
      statusCode: statusCode,
    );
  }

  factory ApiResponse.error(String message, {int? statusCode, ApiErrorType? errorType}) {
    return ApiResponse(
      success: false,
      message: message,
      statusCode: statusCode,
      errorType: errorType,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'success': success,
      'data': data,
      'message': message,
      'statusCode': statusCode,
      'errorType': errorType?.toString(),
    };
  }
}

/// Error types for better error handling
enum ApiErrorType {
  network,
  timeout,
  server,
  unauthorized,
  notFound,
  badRequest,
  unknown,
}