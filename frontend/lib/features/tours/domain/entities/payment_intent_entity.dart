// Checkout credentials and response message used by the booking flow.
class PaymentIntentEntity {
  final String paymentIntentId;
  final String clientSecret;
  final String message;

  PaymentIntentEntity({
    required this.paymentIntentId,
    required this.clientSecret,
    required this.message,
  });
}
