import 'package:frontend/core/network/api_result.dart';

import 'package:frontend/features/auth/domain/entity/signup_entity.dart';
import 'package:frontend/features/auth/domain/usercases/signup_request_model.dart';

abstract class SignupRepository {
  Future<ApiResult<SignupEntity>> signup(SignupParams requestModel);
}
