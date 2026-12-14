// Confirmation supplies the IDs and timestamp. History also includes tour details.
class BookingEntity {
  const BookingEntity({
    required this.userId,
    required this.tourId,
    required this.tourName,
    required this.tourImageCover,
    required this.address,
    required this.message,
    required this.createdAt,
  });

  final String userId;
  final String tourId;
  final String? tourName;
  final String? tourImageCover;
  final String? address;
  final String message;
  final DateTime createdAt;
}
