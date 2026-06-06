import 'package:dio/dio.dart';

class AppFailure {
  final String message;

  AppFailure([this.message = 'Unexpected Error']);

  @override
  String toString() => message;
}

AppFailure handleError(Object error) {
  // Dio errors From API
  if (error is DioException) {
    final response = error.response;
    final data = response?.data;

    if (data is Map<String, dynamic> && data['message'] != null) {
      return AppFailure(data['message'] ?? 'Unexpected API error');
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return AppFailure('Connection timed out');
      case DioExceptionType.sendTimeout:
        return AppFailure('Send timeout');
      case DioExceptionType.receiveTimeout:
        return AppFailure('Receive timeout');
      case DioExceptionType.badResponse:
        return AppFailure(
          response?.statusMessage ?? 'Bad response from server',
        );
      case DioExceptionType.cancel:
        return AppFailure('Request cancelled');
      case DioExceptionType.unknown:
      default:
        return AppFailure('Unexpected network error');
    }
  }

  // For normal general errors
  if (error is String) return AppFailure(error);
  return AppFailure('Unexpected error occurred');
}
