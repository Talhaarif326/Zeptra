// Domain representation consumed by the UI without Retrofit or JSON concerns.
class TourEntity {
  const TourEntity({
    required this.name,
    required this.duration,
    required this.maxGroupSize,
    required this.difficulty,
    required this.ratingsAverage,
    required this.ratingsQuantity,
    required this.price,
    required this.summary,
    required this.description,
    required this.imageCover,
    required this.images,
    required this.startDates,
    required this.guides,
    required this.startLocation,
    required this.locations,
  });

  final String name;
  final int duration;
  final int maxGroupSize;
  final String difficulty;
  final double ratingsAverage;
  final int ratingsQuantity;
  final double price;
  final String summary;
  final String description;
  final String imageCover;
  final List<String> images;
  final List<DateTime> startDates;
  final List<Map<String, dynamic>> guides;
  final StartLocationEntity startLocation;
  final List<TourLocationEntity> locations;
}

// Domain value for the tour's starting GeoJSON location.
class StartLocationEntity {
  const StartLocationEntity({
    required this.description,
    required this.type,
    required this.coordinates,
    required this.address,
  });

  final String description;
  final String type;
  final List<double> coordinates;
  final String address;
}

// Domain value for one scheduled stop on the tour.
class TourLocationEntity {
  const TourLocationEntity({
    required this.id,
    required this.description,
    required this.type,
    required this.coordinates,
    required this.day,
  });

  final String id;
  final String description;
  final String type;
  final List<double> coordinates;
  final int day;
}
