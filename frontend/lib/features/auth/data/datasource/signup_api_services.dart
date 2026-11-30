import 'package:dio/dio.dart';
import 'package:frontend/features/auth/data/model/signup_request_model.dart';
import 'package:frontend/features/auth/data/model/signup_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'signup_api_services.g.dart';

@RestApi()
abstract class SignupApiServices {
  factory SignupApiServices(Dio dio, {String? baseUrl}) = _SignupApiServices;

  @POST('/users/signup')
  Future<SignupResponseModel> signup(@Body() SignupRequestModel requestModel);
}
