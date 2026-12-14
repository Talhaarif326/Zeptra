import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/splash/data/models/get_me_model.dart';
import 'package:retrofit/retrofit.dart';

part 'get_me_api_service.g.dart';

@RestApi()
abstract class GetMeApiService {
  factory GetMeApiService(Dio dio, {String baseUrl}) = _GetMeApiService;

  @GET('/users/me')
  Future<ApiResponse<GetMeModel>> getMe();
}
