import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_service.dart';
import 'package:frontend/features/tours/data/models/booking_confirmation_model/booking_confirmation_model.dart';
import 'package:frontend/features/tours/data/models/payment_intent_model/payment_intent_model.dart';

class FakePaymentApiService extends Fake implements TourApiService {
  ApiResponse<PaymentIntentModel>? paymentIntentResponse;
  ApiResponse<BookingConfirmationModel>? bookingConfirmationResponse;
  String? receivedTourId;
  Map<String, dynamic>? receivedRequestBody;

  @override
  Future<ApiResponse<PaymentIntentModel>> createPaymentIntent({
    required String tourId,
  }) async {
    receivedTourId = tourId;
    return paymentIntentResponse!;
  }

  @override
  Future<ApiResponse<BookingConfirmationModel>> confirmBooking({
    required Map<String, dynamic> requestBody,
  }) async {
    receivedRequestBody = requestBody;
    return bookingConfirmationResponse!;
  }
}
