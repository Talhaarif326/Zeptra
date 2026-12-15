import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/storage/token_storage_service.dart';

// Simulate a failed token write even when the API accepts the credentials.
class FakeTokenStorage extends Fake implements TokenStorageService {
  String? savedToken;

  ApiException? writeError;

  @override
  Future<ApiResult<void>> writeAccessToken(String value) async {
    if (writeError != null) {
      return ApiResult.failure(writeError!);
    }
    savedToken = value;
    return ApiResult.success(null);
  }
}
