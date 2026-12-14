import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/api_status/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/entities/booking_entity.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

part 'booking_event.dart';
part 'booking_state.dart';
part 'booking_bloc.freezed.dart';

// Coordinate intent creation and backend confirmation; the screen owns PaymentSheet.
class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final TourRepository tourRepository;
  BookingBloc({required this.tourRepository}) : super(const BookingState()) {
    on<BookingEvent>((event, emit) async {
      await event.map(
        // Fetch the client secret needed to initialize the native payment sheet.
        createPaymentIntent: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));

          final response = await tourRepository.createPaymentIntent(
            tourId: event.tourId,
          );

          response.when(
            success: (result) {
              emit(
                state.copyWith(
                  clientSecret: result.clientSecret,
                  paymentIntentId: result.paymentIntentId,
                  status: ApiStatus.success,
                  message: result.message,
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  message: error.message,
                ),
              );
            },
          );
        },
        // Ask the backend to verify the intent and persist the booking after checkout.
        confirmBooking: (event) async {
          emit(
            state.copyWith(
              status: ApiStatus.loading,
              paymentIntentId: event.paymentIntentId,
            ),
          );
          final response = await tourRepository.confirmBooking(
            paymentIntentId: event.paymentIntentId,
          );
          response.when(
            success: (result) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  message: result.message,
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  message: error.message,
                ),
              );
            },
          );
        },
        getMyBookings: (_) async {
          emit(state.copyWith(status: ApiStatus.loading));

          final response = await tourRepository.getMyBookings();

          response.when(
            success: (result) {
              emit(
                state.copyWith(
                  bookings: result,
                  status: ApiStatus.success,
                  message:
                      result.firstOrNull?.message ??
                      'Bookings fetched successfully',
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  message: error.message,
                ),
              );
            },
          );
        },
      );
    });
  }
}
