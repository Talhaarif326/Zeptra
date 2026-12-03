import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_services.dart';
import 'package:frontend/features/tours/data/mapper/tour_mapper.dart';

import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

// Coordinate the remote source, error boundary, and model-to-entity conversion.
class TourRepositoryImpl implements TourRepository {
  final TourApiService apiServices;

  TourRepositoryImpl(this.apiServices);

  @override
  Future<ApiResult<List<TourEntity>>> getTours({String? sort}) async {
    // The callback returns entities, so apiSafeCall wraps ApiResult<List<TourEntity>>.
    return apiSafeCall<List<TourEntity>>(() async {
      final response = await apiServices.getTours(sort: sort);
      if (response.data != null) {
        return response.data!.map((tour) => tour.toEntity()).toList();
      }
      throw UnknownApiException(
        statusCode: response.statusCode,
        message: 'The Server Returned No Tours',
      );
    });
  }

  @override
  Future<ApiResult<TourEntity>> createTour({required TourEntity tour}) async {
    return apiSafeCall<TourEntity>(() async {
      final response = await apiServices.createTour(
        tour: tour.toCreateRequestJson(),
      );
      if (response.data == null) {
        throw UnknownApiException(
          message: 'The Server return No Tour Created',
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity();
    });
  }
}
