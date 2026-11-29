import 'package:dio/dio.dart';
import 'package:frontend/features/tours/data/models/tour_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_services.g.dart';

// Declare the remote tours API; Retrofit generates the Dio implementation.
@RestApi()
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

  // Parse the backend response envelope before the repository maps its tour data.
  @GET('/tours')
  Future<TourResponseModel> getTours();
}
