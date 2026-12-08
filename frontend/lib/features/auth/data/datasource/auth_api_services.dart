import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/auth/data/model/forgot_password_request_model/forgot_password_request_model.dart';
import 'package:frontend/features/auth/data/model/login_request_model/login_request_model.dart';
import 'package:frontend/features/auth/data/model/login_request_model/login_response_model.dart';
import 'package:frontend/features/auth/data/model/reset_password_request_model/reset_password_request_model.dart';
import 'package:frontend/features/auth/data/model/reset_password_request_model/reset_password_response_model.dart';
import 'package:frontend/features/auth/data/model/signup_request_model/signup_request_model.dart';
import 'package:frontend/features/auth/data/model/signup_request_model/signup_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_api_services.g.dart';

// Retrofit generates HTTP calls that serialize request models and decode responses.
@RestApi()
abstract class AuthApiServices {
  factory AuthApiServices(Dio dio, {String? baseUrl}) = _AuthApiServices;

  @POST('/users/signup')
  Future<SignupResponseModel> signup(@Body() SignupRequestModel requestModel);
  @POST('/users/login')
  Future<LoginResponseModel> login(@Body() LoginRequestModel requestModel);
  @POST('/users/forgot-password')
  Future<ApiResponse<void>> forgotPassword(
    @Body() ForgotPasswordRequestModel requestModel,
  );
  @PATCH('/users/reset-password/{token}')
  Future<ApiResponse<ResetPasswordResponseModel>> resetPassword(
    @Path('token') String token,
    @Body() ResetPasswordRequestModel requestModel,
  );
}
