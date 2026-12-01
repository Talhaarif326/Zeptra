import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';

import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';

abstract class AuthRepository {
  Future<ApiResult<SignupEntity>> signup(SignupParams params);
  Future<ApiResult<LoginEntity>> login(LoginParams params);
}
