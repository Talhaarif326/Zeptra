// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_confirmation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingConfirmationModel _$BookingConfirmationModelFromJson(
  Map<String, dynamic> json,
) => _BookingConfirmationModel(
  userId: json['userId'] as String,
  tourId: json['tourId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BookingConfirmationModelToJson(
  _BookingConfirmationModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'tourId': instance.tourId,
  'createdAt': instance.createdAt.toIso8601String(),
};
