import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';

// Keep tokens in platform secure storage and return storage failures as ApiResult.
class TokenStorageService {
  final _storage = const FlutterSecureStorage();
  static final String _accessToken = 'access_token';

  Future<ApiResult<String?>> getAccessToken() async {
    return apiSafeCall(() => _storage.read(key: _accessToken));
  }

  Future<ApiResult<void>> writeAccessToken(String value) async {
    return apiSafeCall(() => _storage.write(key: _accessToken, value: value));
  }

  Future<ApiResult<void>> deleteAccessToken() async {
    return apiSafeCall(() => _storage.delete(key: _accessToken));
  }
}
