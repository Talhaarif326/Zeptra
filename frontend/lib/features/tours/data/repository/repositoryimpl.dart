import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/features/tours/data/datasources/api_services.dart';
import 'package:frontend/features/tours/data/mapper/tour_mapper.dart';

import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

import 'package:frontend/features/tours/domain/repository/repository.dart';

// Coordinate the remote source, error boundary, and model-to-entity conversion.
class TourRepositoryImpl implements TourRepository {
  final ApiServices apiServices;

  TourRepositoryImpl(this.apiServices);

  @override
  Future<ApiResult<List<TourEntity>>> getTours() async {
    // The callback returns entities, so apiSafeCall wraps ApiResult<List<TourEntity>>.
    return apiSafeCall<List<TourEntity>>(() async {
      final response = await apiServices.getTours();
      return response.data.map((tour) => tour.toEntity()).toList();
    });
  }
}
