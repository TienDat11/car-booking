import 'package:dio/dio.dart';
import 'package:carbooking/core/error/app_exception.dart';

extension DioExceptionX on DioException {
  AppException toAppException() {
    // Timeout
    if (type == DioExceptionType.connectionTimeout ||
        type == DioExceptionType.receiveTimeout ||
        type == DioExceptionType.sendTimeout) {
      return AppException('ConnectionTimeout');
    }

    // Server responded with non-2xx
    if (type == DioExceptionType.badResponse) {
      final statusCode = response?.statusCode ?? 0;
      final data = response?.data;

      if (statusCode >= 500) {
        return AppException('ServerError');
      }

      if (data is Map && data['message'] != null) {
        final msg = data['message'];

        if (msg is List && msg.isNotEmpty) {
          return ServerException(msg);
        } else if (msg is String && msg.isNotEmpty) {
          return ServerException(msg);
        }
      }

      return ServerException('ServerUnknownError');
    }

    // Cancelled
    if (type == DioExceptionType.cancel) {
      return AppException('RequestCancelled');
    }

    // Network issues (no internet, host lookup failed, etc.)
    if (type == DioExceptionType.connectionError ||
        type == DioExceptionType.unknown) {
      return AppException('NoInternetConnection');
    }

    return AppException('UnexpectedError');
  }
}
