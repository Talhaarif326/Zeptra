import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';
import 'package:frontend/features/auth/domain/entity/reset_password_entity.dart';

import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';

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
