import 'package:frontend/core/network/api_result.dart';

import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

// Define what the tours feature needs without depending on Dio or Retrofit.
abstract class TourRepository {
  Future<ApiResult<List<TourEntity>>> getTours({String? sort});
  Future<ApiResult<TourEntity>> createTour({required TourEntity tour});
}
