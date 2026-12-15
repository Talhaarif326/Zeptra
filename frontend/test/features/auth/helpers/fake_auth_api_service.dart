import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/features/auth/data/datasource/auth_api_service.dart';
import 'package:frontend/features/auth/data/model/login_request_model/login_request_model.dart';
import 'package:frontend/features/auth/data/model/login_request_model/login_response_model.dart';
import 'package:frontend/features/auth/data/model/signup_request_model/signup_request_model.dart';
import 'package:frontend/features/auth/data/model/signup_request_model/signup_response_model.dart';

// Record outgoing request models to check how domain inputs map to API fields.
class FakeAuthApiService extends Fake implements AuthApiService {
  SignupResponseModel? signupResponseModel;
  LoginResponseModel? loginResponseModel;
  LoginRequestModel? loginRequestModel;
  SignupRequestModel? signupRequestModel;

  Exception? exceptionToThrow;

  @override
  Future<LoginResponseModel> login(LoginRequestModel requestModel) async {
    if (exceptionToThrow != null) {
      throw exceptionToThrow!;
    }
    loginRequestModel = requestModel;
    return loginResponseModel!;
  }

  @override
  Future<SignupResponseModel> signup(SignupRequestModel requestModel) async {
    if (exceptionToThrow != null) {
      throw exceptionToThrow!;
    }
    signupRequestModel = requestModel;
    return signupResponseModel!;
  }
}
