// Base failure type carried by ApiResult.failure through the application layers.
sealed class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

// 1. No internet connection or DNS failure
class NetworkException extends ApiException {
  const NetworkException([
    String message = 'No internet connection. Please check your network.',
  ]) : super(message: message);
}

// 2. Request took too long
class TimeoutException extends ApiException {
  const TimeoutException([
    String message = 'Connection timed out. Please try again.',
  ]) : super(message: message, statusCode: 408);
}

// 3. 401 Unauthorized (Expired/Invalid JWT)
class UnauthorizedException extends ApiException {
  const UnauthorizedException([
    String message = 'Session expired. Please log in again.',
  ]) : super(message: message, statusCode: 401);
}

// 4. 403 Forbidden (Valid JWT, but lacks permissions)
class ForbiddenException extends ApiException {
  const ForbiddenException([
    String message = 'You do not have permission to access this resource.',
  ]) : super(message: message, statusCode: 403);
}

// 5. 404 Not Found
class NotFoundException extends ApiException {
  const NotFoundException([
    String message = 'The requested resource was not found.',
  ]) : super(message: message, statusCode: 404);
}

// 6. 500+ Server Crash
class ServerException extends ApiException {
  const ServerException([
    String message = 'Something went wrong on our end. Try again later.',
    int? statusCode = 500,
  ]) : super(message: message, statusCode: statusCode);
}

// 7. Fallback for unexpected errors (parsing issues, etc.)
class UnknownApiException extends ApiException {
  const UnknownApiException({required int statusCode, required String message})
    : super(message: message, statusCode: statusCode);
}

// 8. 400 Bad Request
class BadRequestException extends ApiException {
  const BadRequestException([String message = 'Bad request'])
    : super(message: message, statusCode: 400);
}

// 9. 500 Internal Server Error
class InternalServerErrorException extends ApiException {
  const InternalServerErrorException([String message = 'Internal server error'])
    : super(message: message, statusCode: 500);
}
