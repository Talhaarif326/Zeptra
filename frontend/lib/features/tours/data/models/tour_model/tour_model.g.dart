// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tour_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TourModel _$TourModelFromJson(Map<String, dynamic> json) => _TourModel(
  id: json['_id'] as String,
  name: json['name'] as String,
  duration: (json['duration'] as num?)?.toInt(),
  maxGroupSize: (json['maxGroupSize'] as num?)?.toInt(),
  difficulty: json['difficulty'] as String,
  ratingsAverage: (json['ratingsAverage'] as num?)?.toDouble(),
  ratingsQuantity: (json['ratingsQuantity'] as num?)?.toInt(),
  price: (json['price'] as num).toDouble(),
  summary: json['summary'] as String,
  description: json['description'] as String?,
  imageCover: json['imageCover'] as String,
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
  startDates: (json['startDates'] as List<dynamic>?)
      ?.map((e) => DateTime.parse(e as String))
      .toList(),
  guides: (json['guides'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  startLocation: json['startLocation'] == null
      ? null
      : StartLocationModel.fromJson(
          json['startLocation'] as Map<String, dynamic>,
        ),
  locations: (json['locations'] as List<dynamic>?)
      ?.map((e) => TourLocation.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TourModelToJson(
  _TourModel instance,
) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'duration': instance.duration,
  'maxGroupSize': instance.maxGroupSize,
  'difficulty': instance.difficulty,
  'ratingsAverage': instance.ratingsAverage,
  'ratingsQuantity': instance.ratingsQuantity,
  'price': instance.price,
  'summary': instance.summary,
  'description': instance.description,
  'imageCover': instance.imageCover,
  'images': instance.images,
  'startDates': instance.startDates?.map((e) => e.toIso8601String()).toList(),
  'guides': instance.guides,
  'startLocation': instance.startLocation,
  'locations': instance.locations,
};

_StartLocationModel _$StartLocationModelFromJson(Map<String, dynamic> json) =>
    _StartLocationModel(
      description: json['description'] as String?,
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$StartLocationModelToJson(_StartLocationModel instance) =>
    <String, dynamic>{
      'description': instance.description,
      'type': instance.type,
      'coordinates': instance.coordinates,
      'address': instance.address,
    };

_TourLocation _$TourLocationFromJson(Map<String, dynamic> json) =>
    _TourLocation(
      id: json['_id'] as String,
      description: json['description'] as String?,
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      day: (json['day'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TourLocationToJson(_TourLocation instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'description': instance.description,
      'type': instance.type,
      'coordinates': instance.coordinates,
      'day': instance.day,
    };
