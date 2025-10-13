import 'package:dio/dio.dart';
import 'package:eshop/data/network/failure.dart';

class ErrorHandler implements Exception {
  late Failure failure;
  ErrorHandler.handle(dynamic error) {
    if (error is DioException) {
      // dio error so its an error from response of the api
      failure = _handleError(error);
    } else {
      // default error
      failure = DataSource.DEFAULT.code;
    }
  }
  Failure _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return DataSource.CONNECT_TIMEOUT.code;
      case DioExceptionType.sendTimeout:
        return DataSource.SEND_TIMEOUT.code;
      case DioExceptionType.receiveTimeout:
        return DataSource.RECEIVE_TIMEOUT.code;
      case DioExceptionType.badResponse:
        {
          switch (error.response?.statusCode) {
            case ResponseCode.BAD_REQUEST:
              return _extractApiErrorMessage(error) ??
                  DataSource.BAD_REQUEST.code;
            case ResponseCode.FORBIDDEN:
              return DataSource.FORBIDDEN.code;
            case ResponseCode.UNAUTHORIZED:
              return DataSource.UNAUTHORIZED.code;
            case ResponseCode.NOT_FOUND:
              return DataSource.NOT_FOUND.code;
            case ResponseCode.INTERNAL_SERVER_ERROR:
              return DataSource.INTERNAL_SERVER_ERROR.code;
            case ResponseCode.NO_CONTENT:
              return DataSource.NO_CONTENT.code;
            case ResponseCode.SUCCESS:
              return DataSource.SUCCESS.code;
            default:
              return DataSource.DEFAULT.code;
          }
        }
      case DioExceptionType.cancel:
        return DataSource.CANCEL.code;
      case DioExceptionType.connectionError:
        return DataSource.DEFAULT.code;
      case DioExceptionType.badCertificate:
        return DataSource.DEFAULT.code;
      case DioExceptionType.unknown:
        return DataSource.DEFAULT.code;
    }
  }

  Failure? _extractApiErrorMessage(DioException error) {
    try {
      if (error.response?.data != null) {
        // Try to extract message from response data
        final responseData = error.response!.data;

        if (responseData is Map<String, dynamic> &&
            responseData.containsKey('message')) {
          final message = responseData['message'] as String;
          return Failure(message, code: ResponseCode.BAD_REQUEST);
        }
      }
    } catch (e) {
      // If parsing fails, return null to use default error
    }
    return null;
  }
}

enum DataSource {
  SUCCESS,
  NO_CONTENT,
  BAD_REQUEST,
  FORBIDDEN,
  UNAUTHORIZED,
  NOT_FOUND,
  INTERNAL_SERVER_ERROR,
  CONNECT_TIMEOUT,
  CANCEL,
  RECEIVE_TIMEOUT,
  SEND_TIMEOUT,
  CACHE_ERROR,
  NO_INTERNET_CONNECTION,
  DEFAULT,
}

extension DataSourceExtension on DataSource {
  Failure get code {
    switch (this) {
      case DataSource.SUCCESS:
        return Failure(ResponseMessage.SUCCESS, code: ResponseCode.SUCCESS);
      case DataSource.NO_CONTENT:
        return Failure(
          ResponseMessage.NO_CONTENT,
          code: ResponseCode.NO_CONTENT,
        );
      case DataSource.BAD_REQUEST:
        return Failure('error thamer', code: ResponseCode.BAD_REQUEST);
      case DataSource.FORBIDDEN:
        return Failure(ResponseMessage.FORBIDDEN, code: ResponseCode.FORBIDDEN);
      case DataSource.UNAUTHORIZED:
        return Failure(
          ResponseMessage.UNAUTHORIZED,
          code: ResponseCode.UNAUTHORIZED,
        );
      case DataSource.NOT_FOUND:
        return Failure(ResponseMessage.NOT_FOUND, code: ResponseCode.NOT_FOUND);
      case DataSource.INTERNAL_SERVER_ERROR:
        return Failure(
          ResponseMessage.INTERNAL_SERVER_ERROR,
          code: ResponseCode.INTERNAL_SERVER_ERROR,
        );
      case DataSource.CONNECT_TIMEOUT:
        return Failure(
          ResponseMessage.CONNECT_TIMEOUT,
          code: ResponseCode.CONNECT_TIMEOUT,
        );
      case DataSource.CANCEL:
        return Failure(ResponseMessage.CANCEL, code: ResponseCode.CANCEL);
      case DataSource.RECEIVE_TIMEOUT:
        return Failure(
          ResponseMessage.RECEIVE_TIMEOUT,
          code: ResponseCode.RECEIVE_TIMEOUT,
        );
      case DataSource.SEND_TIMEOUT:
        return Failure(
          ResponseMessage.SEND_TIMEOUT,
          code: ResponseCode.SEND_TIMEOUT,
        );
      case DataSource.CACHE_ERROR:
        return Failure(
          ResponseMessage.CACHE_ERROR,
          code: ResponseCode.CACHE_ERROR,
        );
      case DataSource.NO_INTERNET_CONNECTION:
        return Failure(
          ResponseMessage.NO_INTERNET_CONNECTION,
          code: ResponseCode.NO_INTERNET_CONNECTION,
        );
      case DataSource.DEFAULT:
        return Failure(ResponseMessage.DEFAULT, code: ResponseCode.DEFAULT);
    }
  }
}

class ResponseCode {
  static const int SUCCESS = 200; // success with data
  static const int NO_CONTENT = 201; // success with no data (no content)
  static const int BAD_REQUEST = 400; // failure, API rejected request
  static const int UNAUTHORIZED = 401; // failure, user is not authorized
  static const int FORBIDDEN = 403; // failure, API rejected request
  static const int NOT_FOUND = 404; // failure, not found
  static const int INTERNAL_SERVER_ERROR = 500; // failure, crash in server side
  static const int CONNECT_TIMEOUT = -1;
  static const int CANCEL = -2;
  static const int RECEIVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int CACHE_ERROR = -5;
  static const int NO_INTERNET_CONNECTION = -6;
  static const int DEFAULT = -7;
}

class ResponseMessage {
  static const String SUCCESS = "Success";
  static const String NO_CONTENT = "Success with no data";
  static const String BAD_REQUEST = "Bad request, try again later";
  static const String UNAUTHORIZED = "User is unauthorized, try again later";
  static const String FORBIDDEN = "Forbidden request, try again later";
  static const String NOT_FOUND = "Url is not found, try again later";
  static const String INTERNAL_SERVER_ERROR =
      "Something went wrong, try again later";
  static const String CONNECT_TIMEOUT = "Time out error, try again later";
  static const String CANCEL = "Request was cancelled, try again later";
  static const String RECEIVE_TIMEOUT = "Time out error, try again later";
  static const String SEND_TIMEOUT = "Time out error, try again later";
  static const String CACHE_ERROR = "Cache error, try again later";
  static const String NO_INTERNET_CONNECTION =
      "Please check your internet connection and try again";
  static const String DEFAULT = "Something went wrong, try again later";
}
