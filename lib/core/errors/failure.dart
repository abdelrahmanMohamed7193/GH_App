import 'package:dio/dio.dart';

import '../../lang/lang_keys.dart';

abstract class Failure {
  final String errMessage;
  Failure(this.errMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  factory ServerFailure.fromDioError(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(LangKeys.connectionTimeOut);

      case DioExceptionType.sendTimeout:
        return ServerFailure(LangKeys.sendTimeOut);

      case DioExceptionType.receiveTimeout:
        return ServerFailure(LangKeys.receiveTimeOut);

      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response?.statusCode ?? 0,
          dioException.response?.data,
        );

      case DioExceptionType.cancel:
        return ServerFailure(LangKeys.requestCanceled);

      case DioExceptionType.unknown:
        if (dioException.error.toString().contains("SocketException")) {
          return ServerFailure(LangKeys.noInternet);
        }
        return ServerFailure(LangKeys.unexpectedError);

      default:
        return ServerFailure(LangKeys.somethingWentWrong);
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    String errorMessage = LangKeys.somethingWentWrong;

    if (response is Map<String, dynamic>) {

      // ✅ Validation Errors (422)
      if (statusCode == 422 && response["data"] is Map<String, dynamic>) {
        final Map<String, dynamic> errors =
        response["data"] as Map<String, dynamic>;

        if (errors.isNotEmpty) {
          final String firstKey = errors.keys.first;
          final dynamic firstError = errors[firstKey];

          if (firstError is List && firstError.isNotEmpty) {
            errorMessage = firstError.first.toString();
          }
        }

        return ServerFailure(errorMessage);
      }

      // ✅ Validation Errors (422)
      if (statusCode == 404 && response["data"] is Map<String, dynamic>) {
        final Map<String, dynamic> errors =
        response["data"] as Map<String, dynamic>;

        if (errors.isNotEmpty) {
          final String firstKey = errors.keys.first;
          final dynamic firstError = errors[firstKey];

          if (firstError is List && firstError.isNotEmpty) {
            errorMessage = firstError.first.toString();
          }
        }

        return ServerFailure(errorMessage);
      }

      // الرسالة العامة
      errorMessage = response["message"]?.toString() ?? errorMessage;
    } else if (response is String && response.isNotEmpty) {
      errorMessage = response;
    }

    // حالات status code مختلفة
    if (statusCode == 400 ||
        statusCode == 401 ||
        statusCode == 403 ||
        statusCode == 404 ||
        statusCode == 500) {
      return ServerFailure(errorMessage);
    }

    return ServerFailure(errorMessage);
  }
}
