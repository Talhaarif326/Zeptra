import 'package:frontend/features/tours/data/models/tour_model.dart';
import 'package:frontend/features/tours/domain/entities/tour_entity.dart';

// Prevent API-specific models from crossing into presentation code.
extension TourMapper on TourModel {
  TourEntity toEntity() {
    return TourEntity(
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
      startLocation: StartLocationEntity(
        description: startLocation.description,
        type: startLocation.type,
        coordinates: startLocation.coordinates,
        address: startLocation.address,
      ),
      locations: locations
          .map(
            (location) => TourLocationEntity(
              id: location.id,
              description: location.description,
              type: location.type,
              coordinates: location.coordinates,
              day: location.day,
            ),
          )
          .toList(),
    );
  }
}

extension TourCreateRequestMapper on TourEntity {
  Map<String, dynamic> toCreateRequestJson() {
    return {
      'name': name,
      'duration': duration,
      'maxGroupSize': maxGroupSize,
      'difficulty': difficulty,
      'ratingsAverage': ratingsAverage,
      'ratingsQuantity': ratingsQuantity,
      'price': price,
      'summary': summary,
      'description': description,
      'imageCover': imageCover,
      'images': images,
      'startDates': startDates.map((date) => date.toIso8601String()).toList(),
      'guides': guides,
      'startLocation': {
        'description': startLocation.description,
        'type': startLocation.type,
        'coordinates': startLocation.coordinates,
        'address': startLocation.address,
      },
      'locations': locations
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
