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
        default:
          return UnknownApiException();
      }
    } else if (error is SocketException) {
      return NetworkException('Socket error');
    } else if (error is FormatException || error is TypeError) {
      return UnknownApiException('Failed to parse response');
    }
    return UnknownApiException();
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
        return UnknownApiException('Unknown error');
    }
  }
}
