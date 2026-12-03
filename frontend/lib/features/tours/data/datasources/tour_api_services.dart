import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/models/tour_model.dart';
import 'package:retrofit/retrofit.dart';

part 'tour_api_services.g.dart';

// Declare the remote tours API; Retrofit generates the Dio implementation.
@RestApi()
abstract class TourApiService {
  factory TourApiService(Dio dio, {String? baseUrl}) = _TourApiService;

  // Parse the backend response envelope before the repository maps its tour data.
  @GET('/tours')
  Future<ApiResponse<List<TourModel>>> getTours({@Query('sort') String? sort});

  @POST('/tours')
  Future<ApiResponse<TourModel>> createTour({
    @Body() required Map<String, dynamic> tour,
  });
}
