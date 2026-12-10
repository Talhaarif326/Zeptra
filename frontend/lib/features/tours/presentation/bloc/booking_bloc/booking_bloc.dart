import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/apistatus/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/tours/domain/repository/tour_repository.dart';

part 'booking_event.dart';
part 'booking_state.dart';
part 'booking_bloc.freezed.dart';

// Coordinate intent creation and backend confirmation; the screen owns PaymentSheet.
class BookingBloc extends Bloc<BookingBlocEvent, BookingBlocState> {
  final TourRepository tourRepository;
  BookingBloc({required this.tourRepository})
    : super(const BookingBlocState()) {
    on<BookingBlocEvent>((event, emit) async {
      await event.map(
        // Fetch the client secret needed to initialize the native payment sheet.
        onSubmitBooking: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));

          final response = await tourRepository
              .createPaymentIntentForBookingTour(tourId: event.tourId);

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
        onConfirmBooking: (event) async {
          emit(
            state.copyWith(
              status: ApiStatus.loading,
              paymentIntentId: event.paymentIntentId,
            ),
          );
          final response = await tourRepository.confirmPaymentForBookingTour(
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
      );
    });
  }
}
