part of 'booking_bloc.dart';

// Separate starting checkout from confirming the resulting Stripe payment intent.
@freezed
sealed class BookingEvent with _$BookingEvent {
  const factory BookingEvent.createPaymentIntent({required String tourId}) =
      _CreatePaymentIntent;
  const factory BookingEvent.confirmBooking({required String paymentIntentId}) =
      _ConfirmBooking;

  const factory BookingEvent.getMyBookings() = _GetMyBookings;
}
