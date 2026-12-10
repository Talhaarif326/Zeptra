// Booking confirmation data exposed to presentation without JSON dependencies.
class BookingEntity {
  const BookingEntity({
    required this.userId,
    required this.tourId,
    required this.message,
    required this.createdAt,
  });

  final String userId;
  final String tourId;
  final String message;
  final DateTime createdAt;
}
