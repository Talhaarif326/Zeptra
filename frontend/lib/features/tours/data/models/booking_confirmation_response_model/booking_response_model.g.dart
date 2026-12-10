// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingResponseModel _$BookingResponseModelFromJson(
  Map<String, dynamic> json,
) => _BookingResponseModel(
  userId: json['userId'] as String,
  tourId: json['tourId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BookingResponseModelToJson(
  _BookingResponseModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'tourId': instance.tourId,
  'createdAt': instance.createdAt.toIso8601String(),
};
