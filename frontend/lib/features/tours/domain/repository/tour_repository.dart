import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';
import 'package:frontend/features/tours/domain/entities/payment_intent_entity.dart';

import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

// Define what the tours feature needs without depending on Dio or Retrofit.
abstract class TourRepository {
  Future<ApiResult<List<TourEntity>>> getTours({String? sort});
  Future<ApiResult<TourEntity>> createTour({required TourEntity tour});
  // Prepare checkout, then confirm payment through the backend in a separate call.
  Future<ApiResult<PaymentIntentEntity>> createPaymentIntentForBookingTour({
    required String tourId,
  });
  Future<ApiResult<BookingEntity>> confirmPaymentForBookingTour({
    required String paymentIntentId,
  });
}
