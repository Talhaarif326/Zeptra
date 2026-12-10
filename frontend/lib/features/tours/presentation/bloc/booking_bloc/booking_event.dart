part of 'booking_bloc.dart';

// Separate starting checkout from confirming the resulting Stripe payment intent.
@freezed
sealed class BookingBlocEvent with _$BookingBlocEvent {
  const factory BookingBlocEvent.onSubmitBooking({required String tourId}) =
      _OnSubmitBooking;
  const factory BookingBlocEvent.onConfirmBooking({
    required String paymentIntentId,
  }) = _OnConfirmBooking;
}
