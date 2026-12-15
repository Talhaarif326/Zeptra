import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/auth_types.dart';

// Authentication callers receive domain results or typed failures through ApiResult.
abstract class AuthRepository {
  Future<ApiResult<SignupEntity>> signup(SignupParams params);
  Future<ApiResult<LoginEntity>> login(LoginParams params);
  Future<ApiResult<String>> forgotPassword(String email);
  Future<ApiResult<ResetPasswordEntity>> resetPassword(
    String token,
    ResetPasswordParams params,
  );
}
