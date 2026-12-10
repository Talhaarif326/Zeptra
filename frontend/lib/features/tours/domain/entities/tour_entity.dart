// Domain representation consumed by the UI without Retrofit or JSON concerns.
class TourEntity {
  const TourEntity({
    this.id,
    required this.name,
    // Creation can omit optional details and let the backend apply defaults.
    this.duration,
    this.maxGroupSize,
    required this.difficulty,
    this.ratingsAverage,
    this.ratingsQuantity,
    required this.price,
    required this.summary,
    this.description,
    required this.imageCover,
    this.images,
    this.startDates,
    this.guides,
    this.startLocation,
    this.locations,
  });
  // Fetched tours have an ID for booking; a new tour may not have one yet.
  final String? id;
  final String name;
  final int? duration;
  final int? maxGroupSize;
  final String difficulty;
  final double? ratingsAverage;
  final int? ratingsQuantity;
  final double price;
  final String summary;
  final String? description;
  final String imageCover;
  final List<String>? images;
  final List<DateTime>? startDates;
  final List<Map<String, dynamic>>? guides;
  final StartLocationEntity? startLocation;
  final List<TourLocationEntity>? locations;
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
    // MongoDB assigns the stop ID after creation.
    this.id,
    required this.description,
    required this.type,
    required this.coordinates,
    this.day,
  });

  final String? id;
  final String description;
  final String type;
  final List<double> coordinates;
  final int? day;
}
