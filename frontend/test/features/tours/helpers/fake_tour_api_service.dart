import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_service.dart';
import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';

class FakeTourApiService extends Fake implements TourApiService {
  FakeTourApiService({
    this.getTourApiResponse,
    this.createTourApiResponse,
    this.receivedBody,
  });
  ApiResponse<List<TourModel>>? getTourApiResponse;
  ApiResponse<TourModel>? createTourApiResponse;

  FormData? receivedBody;

  @override
  Future<ApiResponse<List<TourModel>>> getTours({String? sort}) async {
    return getTourApiResponse!;
  }

  @override
  Future<ApiResponse<TourModel>> createTour({required FormData tour}) async {
    receivedBody = tour;
    return createTourApiResponse!;
  }
}
