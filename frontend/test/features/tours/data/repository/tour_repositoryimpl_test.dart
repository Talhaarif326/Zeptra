import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_services.dart';
import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';
import 'package:frontend/features/tours/data/repository/tour_repositoryimpl.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

class FakeApiService extends Fake implements TourApiService {
  FakeApiService({
    this.getTourApiResponse,
    this.createTourApiResponse,
    this.receivedBody,
  });
  final ApiResponse<List<TourModel>>? getTourApiResponse;
  final ApiResponse<TourModel>? createTourApiResponse;
  Map<String, dynamic>? receivedBody;
  @override
  Future<ApiResponse<List<TourModel>>> getTours({String? sort}) async {
    return getTourApiResponse!;
  }

  @override
  Future<ApiResponse<TourModel>> createTour({
    required Map<String, dynamic> tour,
  }) async {
    receivedBody = tour;
    return createTourApiResponse!;
  }
}

void main() {
  final tourEntity = TourEntity(
    name: "Tour 2",
    difficulty: 'easy',
    price: 150,
    summary: 'A great tour',
    imageCover: 'image1.jpg',
  );
  final getToursModel = TourModel(
    id: '1',
    name: 'Tour 1',
    difficulty: 'easy',
    price: 100,
    summary: 'A great tour',
    imageCover: 'image1.jpg',
  );
  final createTourModel = TourModel(
    id: '1',
    name: 'Tour 2',
    difficulty: 'easy',
    price: 100,
    summary: 'A great tour',
    imageCover: 'image1.jpg',
  );

  group("Repository test", () {
    test('getTours return a list of entities mapped from api models', () async {
      // Arrange
      // Set up inputs and repository responses.
      final fakeApi = FakeApiService(
        getTourApiResponse: ApiResponse<List<TourModel>>(
          status: 'success',
          statusCode: 200,
          message: 'Tours fetched successfully',
          data: [getToursModel],
        ),
      );
      // Act
      // Call the method or dispatch the BLoC event under test.
      final repository = TourRepositoryImpl(fakeApi);
      final response = await repository.getTours();
      // Assert

      response.when(
        success: (tours) {
          expect(tours.length, 1);
          expect(tours.first.name, 'Tour 1');
          expect(tours.first.price, 100);
          expect(tours.first.difficulty, 'easy');
          expect(tours.first.summary, 'A great tour');
          expect(tours.first.imageCover, 'image1.jpg');
        },
        failure: (err) {
          fail('Expected success but got failure: $err');
        },
      );
    });

    test('createTour creates a tour and return that tour entity', () async {
      // Arrange
      // Set up inputs and repository responses.
      final fakeApi = FakeApiService(
        createTourApiResponse: ApiResponse<TourModel>(
          status: 'success',
          statusCode: 201,
          message: 'Tour created successfully',
          data: createTourModel,
        ),
      );
      // Act
      // Call the method or dispatch the BLoC event under test.
      final repository = TourRepositoryImpl(fakeApi);
      final response = await repository.createTour(tour: tourEntity);
      // Assert

      expect(fakeApi.receivedBody?['name'], 'Tour 2');
      expect(fakeApi.receivedBody?['difficulty'], 'easy');
      expect(fakeApi.receivedBody?['price'], 150);
      expect(fakeApi.receivedBody?['summary'], 'A great tour');
      expect(fakeApi.receivedBody?['imageCover'], 'image1.jpg');

      response.when(
        success: (tour) {
          expect(tour.name, 'Tour 2');
          expect(tour.difficulty, 'easy');
          expect(tour.price, 100);
          expect(tour.summary, 'A great tour');
          expect(tour.imageCover, 'image1.jpg');
        },
        failure: (err) {
          fail('Expected success but got failure: $err');
        },
      );
    });
  });
}
