import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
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

extension TourFormDataMapper on TourEntity {
  Future<FormData> toFormData() async {
    final Map<String, dynamic> formData = {};
    final json = toCreateRequestJson();

    // Device paths stay local. Attach the file contents separately below.
    json.forEach((key, value) {
      if (value == null || key == 'imageCover' || key == 'images') return;

      // The upload middleware decodes nested fields from JSON after Multer reads them.
      if (value is List || value is Map) {
        formData[key] = jsonEncode(value);
      } else {
        formData[key] = value;
      }
    });
    final formDataInstance = FormData.fromMap(formData);

    // Send one imageCover part and repeat the images key for gallery files.
    if (imageCover.isNotEmpty) {
      if (File(imageCover).existsSync()) {
        formDataInstance.files.add(
          MapEntry(
            'imageCover',
            await MultipartFile.fromFile(
              imageCover,
              contentType: DioMediaType('image', 'jpeg'),
            ),
          ),
        );
      }
    }

    if (images != null && images!.isNotEmpty) {
      for (final path in images!) {
        if (File(path).existsSync()) {
          formDataInstance.files.add(
            MapEntry(
              'images',
              await MultipartFile.fromFile(
                path,
                contentType: DioMediaType('image', 'jpeg'),
              ),
            ),
          );
        }
      }
    }

    return formDataInstance;
  }
}
