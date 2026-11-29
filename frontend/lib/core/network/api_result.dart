import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/errors/api_exceptions.dart';

part 'api_result.freezed.dart';

// Give repositories one typed return shape for successful data and expected failures.
@freezed
sealed class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.success(T data) = ApiSuccess<T>;
  const factory ApiResult.failure(ApiException error) = ApiFailure<T>;
}
