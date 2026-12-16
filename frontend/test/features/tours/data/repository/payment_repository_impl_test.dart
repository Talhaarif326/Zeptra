import 'package:frontend/features/tours/data/repository/tour_repository_impl.dart';

import '../../tours_test_support.dart';

void main() {
  late FakePaymentApiService fakeApi;
  late TourRepositoryImpl repository;

  setUp(() {
    fakeApi = FakePaymentApiService();
    repository = TourRepositoryImpl(fakeApi);
  });

  group('Payment repository tests', () {
    test('creates a payment intent for the requested tour', () async {
      fakeApi.paymentIntentResponse = paymentIntentApiResponse;

      final response = await repository.createPaymentIntent(
        tourId: 'test-tour-id',
      );

      expect(fakeApi.receivedTourId, 'test-tour-id');
      response.when(
        success: (result) {
          expect(result.clientSecret, 'test-secret');
          expect(result.paymentIntentId, 'test-payment-intent-id');
          expect(result.message, 'Payment intent created successfully');
        },
        failure: (err) {
          fail('Expected success but got failure: $err');
        },
      );
    });

    test('confirms booking with the payment intent request body', () async {
      fakeApi.bookingConfirmationResponse = bookingConfirmationApiResponse;

      final response = await repository.confirmBooking(
        paymentIntentId: 'test-payment-intent-id',
      );

      expect(fakeApi.receivedRequestBody, {
        'paymentIntentId': 'test-payment-intent-id',
      });
      response.when(
        success: (result) {
          expect(result.userId, 'test-user-id');
          expect(result.tourId, 'test-tour-id');
          expect(result.createdAt, isNotNull);
          expect(result.message, 'Booking confirmed successfully');
        },
        failure: (err) {
          fail('Expected success but got failure: $err');
        },
      );
    });
  });
}
