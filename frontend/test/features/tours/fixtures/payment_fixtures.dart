import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/models/booking_confirmation_model/booking_confirmation_model.dart';
import 'package:frontend/features/tours/data/models/payment_intent_model/payment_intent_model.dart';

final paymentIntentApiResponse = ApiResponse<PaymentIntentModel>(
  status: 'success',
  statusCode: 201,
  message: 'Payment intent created successfully',
  data: PaymentIntentModel(
    clientSecret: 'test-secret',
    paymentIntentId: 'test-payment-intent-id',
  ),
);

final bookingConfirmationApiResponse =
    ApiResponse<BookingConfirmationModel>(
      status: 'success',
      statusCode: 200,
      message: 'Booking confirmed successfully',
      data: BookingConfirmationModel(
        userId: 'test-user-id',
        tourId: 'test-tour-id',
        createdAt: DateTime(2026, 1, 1),
      ),
    );
