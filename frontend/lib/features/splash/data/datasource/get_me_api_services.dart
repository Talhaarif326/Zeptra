import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/splash/data/models/get_me_model.dart';
import 'package:retrofit/retrofit.dart';

part 'get_me_api_services.g.dart';

@RestApi()
abstract class GetMeApiServices {
  factory GetMeApiServices(Dio dio, {String baseUrl}) = _GetMeApiServices;

  @GET('/users/me')
  Future<ApiResponse<GetMeModel>> getMe();
}
