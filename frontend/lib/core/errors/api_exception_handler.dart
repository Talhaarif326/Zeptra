import 'dart:io';

import 'package:dio/dio.dart';
import 'package:frontend/core/errors/api_exceptions.dart';

// Translate infrastructure errors into failures understood by repositories and BLoCs.
class ApiExceptionHandler {
  static ApiException handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return TimeoutException(
            error.response?.statusMessage ?? 'Connection timeout',
          );
        case DioExceptionType.sendTimeout:
          return TimeoutException(
            error.response?.statusMessage ?? 'Send timeout',
          );
        case DioExceptionType.receiveTimeout:
          return TimeoutException(
            error.response?.statusMessage ?? 'Receive timeout',
          );
        case DioExceptionType.connectionError:
          return NetworkException(
            error.response?.statusMessage ?? 'Connection error',
          );
        case DioExceptionType.badResponse:
          final response = error.response;
          var message = response?.statusMessage ?? 'Unknown error';
          if (response?.statusCode == 401) {
            message = response?.data['message'] ?? 'Unknown error';
          }
          return ApiExceptionHandler.handleStatusCode(
            error.response?.statusCode ?? 500,
            message,
          );
        case DioExceptionType.unknown:
          return UnknownApiException(
            message: error.toString(),
            statusCode: 500,
          );
        default:
          return UnknownApiException(
            message: error.toString(),
            statusCode: 500,
          );
      }
    } else if (error is SocketException) {
      return NetworkException('Socket error');
    } else if (error is FormatException) {
      return UnknownApiException(message: 'Format Error', statusCode: 500);
    } else if (error is TypeError) {
      return UnknownApiException(message: 'Type Error', statusCode: 500);
    }

    return UnknownApiException(message: error.toString(), statusCode: 500);
  }

  static ApiException handleStatusCode(int statusCode, String message) {
    // Keep HTTP status knowledge outside presentation code.
    switch (statusCode) {
      case 400:
        return BadRequestException(message);
      case 401:
        return UnauthorizedException(message);
      case 404:
        return NotFoundException(message);
      case 500:
        return InternalServerErrorException(message: message);
      default:
        return UnknownApiException(message: message, statusCode: statusCode);
    }
  }
}
