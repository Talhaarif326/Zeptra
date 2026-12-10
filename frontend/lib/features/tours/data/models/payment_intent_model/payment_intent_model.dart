import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_intent_model.freezed.dart';
part 'payment_intent_model.g.dart';

// Checkout response fields; the repository validates them before use.
@freezed
sealed class PaymentIntentModel with _$PaymentIntentModel {
  const factory PaymentIntentModel({
    required String? clientSecret,
    required String? paymentIntentId,
  }) = _PaymentIntentModel;

  factory PaymentIntentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentIntentModelFromJson(json);
}
