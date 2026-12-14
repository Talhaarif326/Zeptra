import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_response.dart';
import 'package:frontend/features/tours/data/models/booking_confirmation_model/booking_confirmation_model.dart';
import 'package:frontend/features/tours/data/models/booking_list_item_model/booking_list_item_model.dart';
import 'package:frontend/features/tours/data/models/payment_intent_model/payment_intent_model.dart';
import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';
import 'package:retrofit/retrofit.dart';

part 'tour_api_service.g.dart';

// Declare the remote tours API; Retrofit generates the Dio implementation.
@RestApi()
abstract class TourApiService {
  factory TourApiService(Dio dio, {String? baseUrl}) = _TourApiService;

  // Parse the backend response envelope before the repository maps its tour data.
  @GET('/tours')
  Future<ApiResponse<List<TourModel>>> getTours({@Query('sort') String? sort});

  @POST('/tours')
  Future<ApiResponse<TourModel>> createTour({@Body() required FormData tour});

  // Request Stripe checkout credentials for the selected tour.
  @POST('/booking/{id}/create-payment-intent')
  Future<ApiResponse<PaymentIntentModel>> createPaymentIntent({
    @Path('id') required String tourId,
  });

  // Send the intent ID so the backend can verify payment and create a booking.
  @POST('/booking/confirm-payment')
  Future<ApiResponse<BookingConfirmationModel>> confirmBooking({
    @Body() required Map<String, dynamic> requestBody,
  });
  // The bearer token identifies the account whose bookings to return.
  @GET('/booking')
  Future<ApiResponse<List<BookingListItemModel>>> getMyBookings();
}
