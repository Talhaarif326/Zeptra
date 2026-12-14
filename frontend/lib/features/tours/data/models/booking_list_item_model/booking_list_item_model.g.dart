// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_list_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookingListItemModel _$BookingListItemModelFromJson(
  Map<String, dynamic> json,
) => _BookingListItemModel(
  tour: BookedTourModel.fromJson(json['tourId'] as Map<String, dynamic>),
  userId: json['userId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$BookingListItemModelToJson(
  _BookingListItemModel instance,
) => <String, dynamic>{
  'tourId': instance.tour,
  'userId': instance.userId,
  'createdAt': instance.createdAt.toIso8601String(),
};

_BookedTourModel _$BookedTourModelFromJson(Map<String, dynamic> json) =>
    _BookedTourModel(
      id: json['_id'] as String,
      name: json['name'] as String,
      startLocation: StartLocationModel.fromJson(
        json['startLocation'] as Map<String, dynamic>,
      ),
      imageCover: json['imageCover'] as String,
    );

Map<String, dynamic> _$BookedTourModelToJson(_BookedTourModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'startLocation': instance.startLocation,
      'imageCover': instance.imageCover,
    };
