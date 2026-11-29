part of 'tours_bloc.dart';

// Presentation event requesting the current tour collection.
@freezed
sealed class ToursEvent with _$ToursEvent {
  const factory ToursEvent.getAllTours() = _GetAllTours;
}
