import 'package:dio/dio.dart';

import 'server_faliuer.dart';

class ApiErrorHandler {
  static ServerFailure handle(DioException error, {String? defaultMessage}) {
    final responseData = error.response?.data;
    String message = defaultMessage ?? 'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً';

    Map<String, List<String>>? errors;

    if (responseData is Map) {
      message =
          responseData['detail']?.toString() ??
          responseData['message']?.toString() ??
          responseData['title']?.toString() ??
          responseData['error']?.toString() ??
          message;

      if (responseData['errors'] is Map) {
        errors = (responseData['errors'] as Map).map(
          (key, value) => MapEntry(
            key.toString(),
            value is List
                ? value.map((e) => e.toString()).toList()
                : [value.toString()],
          ),
        );
      }
    } else if (responseData is String && responseData.trim().isNotEmpty) {
      message = responseData;
    }

    if (message == (defaultMessage ?? 'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً') &&
        defaultMessage == null) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          message = 'انتهت مهلة الاتصال بالخادم، يرجى التأكد من اتصال الإنترنت';
          break;
        case DioExceptionType.connectionError:
          message = 'تعذر الاتصال بالخادم، يرجى التحقق من اتصال الإنترنت';
          break;
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 401 || statusCode == 403) {
            message = 'غير مصرح، يرجى إعادة تسجيل الدخول';
          } else if (statusCode == 404) {
            message = 'البيانات المطلوبة غير موجودة';
          } else if (statusCode != null && statusCode >= 500) {
            message = 'حدث خطأ في الخادم ($statusCode)';
          }
          break;
        default:
          message = 'حدث خطأ في الاتصال بالخادم';
      }
    }

    return ServerFailure(
      statusCode: error.response?.statusCode?.toString() ?? '500',
      message: message,
      errors: errors,
    );
  }
}
