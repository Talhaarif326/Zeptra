import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/entity/login_entity.dart';
import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/params/auth_params.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';

// Capture submitted credentials so tests can verify what each BLoC sends.
class FakeAuthRepository extends Fake implements AuthRepository {
  ApiResult<LoginEntity>? loginResult;

  LoginParams? capturedLoginParams;

  @override
  Future<ApiResult<LoginEntity>> login(LoginParams params) async {
    capturedLoginParams = params;
    return loginResult!;
  }

  ApiResult<SignupEntity>? signupResult;

  SignupParams? capturedSignupParams;

  @override
  Future<ApiResult<SignupEntity>> signup(SignupParams params) async {
    capturedSignupParams = params;
    return signupResult!;
  }
}
