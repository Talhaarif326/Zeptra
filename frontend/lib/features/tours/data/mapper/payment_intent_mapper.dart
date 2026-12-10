import 'package:frontend/features/tours/data/models/payment_intent_model/payment_intent_model.dart';
import 'package:frontend/features/tours/domain/entities/payment_intent_entity.dart';

// Convert checkout transport data into the values consumed by BookingBloc.
extension PaymentIntentModelMapper on PaymentIntentModel {
  PaymentIntentEntity toEntity({required String message}) {
    return PaymentIntentEntity(
      paymentIntentId: paymentIntentId ?? '',
      clientSecret: clientSecret ?? '',
      message: message,
    );
  }
}
