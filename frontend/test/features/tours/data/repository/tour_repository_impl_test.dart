import 'dart:io';

import 'package:frontend/features/tours/data/repository/tour_repository_impl.dart';

import '../../tours_test_support.dart';

void main() {
  late FakeTourApiService fakeApi;
  late TourRepositoryImpl repository;
  late TourEntity tourEntity;

  setUp(() async {
    fakeApi = FakeTourApiService();
    repository = TourRepositoryImpl(fakeApi);

    // Multipart uploads need a readable file, so each test owns a temporary image.
    final tempDir = await Directory.systemTemp.createTemp('tour_test_');
    addTearDown(() => tempDir.delete(recursive: true));
    final tempImageFile = File('${tempDir.path}/image1.jpg');
    await tempImageFile.writeAsBytes([0, 1, 2, 3]);
    tourEntity = createTourEntity(imageCover: tempImageFile.path);
  });

  group('Tour repository tests', () {
    test('getTours return a list of entities mapped from api models', () async {
      fakeApi.getTourApiResponse = getToursApiResponse;

      final response = await repository.getTours();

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
      fakeApi.createTourApiResponse = createTourApiResponse;

      final response = await repository.createTour(tour: tourEntity);
      final receivedFields = Map.fromEntries(fakeApi.receivedBody!.fields);
      final receivedFiles = fakeApi.receivedBody!.files;
      expect(receivedFields['name'], 'Tour 2');
      expect(receivedFields['difficulty'], 'easy');
      expect(double.parse(receivedFields['price']!), 150);
      expect(receivedFields['summary'], 'A great tour');
      expect(
        receivedFiles.any(
          (file) =>
              file.key == 'imageCover' && file.value.filename == 'image1.jpg',
        ),
        true,
      );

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
