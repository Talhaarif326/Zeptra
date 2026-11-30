import 'package:dio/dio.dart';
import 'package:frontend/core/errors/api_exception_handler.dart';
import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';

// Execute a data-layer operation and convert supported exceptions into ApiResult.
Future<ApiResult<T>> apiSafeCall<T>(Future<T> Function() apiCall) async {
  try {
    final data = await apiCall();
    return ApiResult.success(data);
  } on DioException catch (error) {
    // Dio owns transport and non-2xx response failures.
    return ApiResult.failure(ApiExceptionHandler.handle(error));
  } on ApiException catch (error) {
    // Preserve failures already expressed with the application's exception types.
    return ApiResult.failure(ApiExceptionHandler.handle(error));
  } catch (error) {
    return ApiResult.failure(ApiExceptionHandler.handle(error));
  }
}
