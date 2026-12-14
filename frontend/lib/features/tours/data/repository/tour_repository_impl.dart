import 'package:frontend/core/errors/api_exceptions.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/network/api_safe_call.dart';
import 'package:frontend/features/tours/data/datasources/tour_api_service.dart';
import 'package:frontend/features/tours/data/mapper/booking_mapper.dart';
import 'package:frontend/features/tours/data/mapper/payment_intent_mapper.dart';
import 'package:frontend/features/tours/data/mapper/tour_mapper.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';
import 'package:frontend/features/tours/domain/entities/payment_intent_entity.dart';

import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

// Coordinate the remote source, error boundary, and model-to-entity conversion.
class TourRepositoryImpl implements TourRepository {
  final TourApiService apiService;

  TourRepositoryImpl(this.apiService);

  @override
  Future<ApiResult<List<TourEntity>>> getTours({String? sort}) async {
    // The callback returns entities, so apiSafeCall wraps ApiResult<List<TourEntity>>.
    return apiSafeCall<List<TourEntity>>(() async {
      final response = await apiService.getTours(sort: sort);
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
    final formData = await tour.toFormData();
    return apiSafeCall<TourEntity>(() async {
      final response = await apiService.createTour(tour: formData);
      if (response.data == null) {
        throw UnknownApiException(
          message: 'The Server return No Tour Created',
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity();
    });
  }

  // Reject incomplete checkout credentials before they reach PaymentSheet.
  @override
  Future<ApiResult<PaymentIntentEntity>> createPaymentIntent({
    required String tourId,
  }) {
    return apiSafeCall<PaymentIntentEntity>(() async {
      final response = await apiService.createPaymentIntent(tourId: tourId);
      if (response.data == null ||
          (response.data!.clientSecret?.isEmpty ?? true) ||
          (response.data!.paymentIntentId?.isEmpty ?? true)) {
        throw UnknownApiException(
          message: response.message,
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }

  // Map confirmation data into the domain and convert API failures consistently.
  @override
  Future<ApiResult<BookingEntity>> confirmBooking({
    required String paymentIntentId,
  }) {
    return apiSafeCall<BookingEntity>(() async {
      final response = await apiService.confirmBooking(
        requestBody: {'paymentIntentId': paymentIntentId},
      );
      if (response.data == null) {
        throw UnknownApiException(
          message: response.message,
          statusCode: response.statusCode,
        );
      }
      return response.data!.toEntity(message: response.message);
    });
  }

  @override
  Future<ApiResult<List<BookingEntity>>> getMyBookings() {
    return apiSafeCall(() async {
      final response = await apiService.getMyBookings();
      print('response.data: ${response.data}');
      if (response.data != null && response.data!.isNotEmpty) {
        return response.data!
            .map((booking) => booking.toEntity(message: response.message))
            .toList();
      }
      throw UnknownApiException(
        statusCode: response.statusCode,
        message: response.message,
      );
    });
  }
}
