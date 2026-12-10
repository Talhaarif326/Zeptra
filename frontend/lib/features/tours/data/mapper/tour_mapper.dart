import 'package:frontend/features/tours/data/models/tour_model/tour_model.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

// Prevent API-specific models from crossing into presentation code.
extension TourMapper on TourModel {
  TourEntity toEntity() {
    return TourEntity(
      // Preserve the backend identifier used when starting checkout.
      id: id,
      name: name,
      duration: duration,
      maxGroupSize: maxGroupSize,
      difficulty: difficulty,
      ratingsAverage: ratingsAverage,
      ratingsQuantity: ratingsQuantity,
      price: price,
      summary: summary,
      description: description,
      imageCover: imageCover,
      images: images,
      startDates: startDates,
      guides: guides,
      // Nested location metadata can be missing even when the point exists.
      startLocation: startLocation == null
          ? null
          : StartLocationEntity(
              description: startLocation!.description ?? '',
              type: startLocation!.type ?? 'Point',
              coordinates: startLocation!.coordinates ?? const <double>[],
              address: startLocation!.address ?? '',
            ),
      locations: locations
          ?.map(
            (location) => TourLocationEntity(
              id: location.id,
              description: location.description ?? '',
              type: location.type ?? 'Point',
              coordinates: location.coordinates ?? const <double>[],
              day: location.day ?? 0,
            ),
          )
          .toList(),
    );
  }
}

// Omit absent optional values so backend defaults and validation still apply.
extension TourCreateRequestMapper on TourEntity {
  Map<String, dynamic> toCreateRequestJson() {
    return {
      'name': name,
      if (duration != null) 'duration': duration,
      if (maxGroupSize != null) 'maxGroupSize': maxGroupSize,
      'difficulty': difficulty,
      if (ratingsAverage != null) 'ratingsAverage': ratingsAverage,
      if (ratingsQuantity != null) 'ratingsQuantity': ratingsQuantity,
      'price': price,
      'summary': summary,
      if (description != null) 'description': description,
      'imageCover': imageCover,
      if (images != null) 'images': images,
      if (startDates != null)
        'startDates': startDates!
            .map((date) => date.toIso8601String())
            .toList(),
      if (guides != null) 'guides': guides,
      if (startLocation != null)
        'startLocation': {
          'description': startLocation!.description,
          'type': startLocation!.type,
          'coordinates': startLocation!.coordinates,
          'address': startLocation!.address,
        },
      if (locations != null)
        'locations': locations!
            .map(
              (location) => {
                'description': location.description,
                'type': location.type,
                'coordinates': location.coordinates,
                'day': location.day,
              },
            )
            .toList(),
    };
  }
}
