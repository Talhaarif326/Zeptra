import 'dart:io';

import 'package:dio/dio.dart';
import 'package:frontend/core/errors/api_exceptions.dart';

// Translate infrastructure errors into failures understood by repositories and BLoCs.
class ApiExceptionHandler {
  static ApiException handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return TimeoutException('Connection timeout');
        case DioExceptionType.sendTimeout:
          return TimeoutException('Send timeout');
        case DioExceptionType.receiveTimeout:
          return TimeoutException('Receive timeout');
        case DioExceptionType.connectionError:
          return NetworkException('Connection error');
        case DioExceptionType.badResponse:
          return ApiExceptionHandler.handleStatusCode(
            error.response?.statusCode ?? 500,
          );
        case DioExceptionType.unknown:
          return UnknownApiException(message: 'Unknown error', statusCode: 500);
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

  static ApiException handleStatusCode(int statusCode) {
    // Keep HTTP status knowledge outside presentation code.
    switch (statusCode) {
      case 400:
        return BadRequestException('Bad request');
      case 401:
        return UnauthorizedException('Unauthorized');
      case 404:
        return NotFoundException('Not found');
      case 500:
        return InternalServerErrorException('Internal server error');
      default:
        return UnknownApiException(
          message: 'Unknown error',
          statusCode: statusCode,
        );
    }
  }
}
