part of 'create_tour_bloc.dart';

// Field events update the shared form state; submitTour submits its current values.
@freezed
sealed class CreateTourEvent with _$CreateTourEvent {
  const factory CreateTourEvent.tourNameChanged(String name) = _TourNameChanged;
  const factory CreateTourEvent.priceChanged(double price) = _PriceChanged;
  const factory CreateTourEvent.difficultyChanged(String difficulty) =
      _DifficultyChanged;
  const factory CreateTourEvent.summaryChanged(String summary) =
      _SummaryChanged;
  const factory CreateTourEvent.coverImageChanged(String coverImage) =
      _CoverImageChanged;
  const factory CreateTourEvent.latitudeChanged(double latitude) =
      _LatitudeChanged;
  const factory CreateTourEvent.longitudeChanged(double longitude) =
      _LongitudeChanged;
  const factory CreateTourEvent.startLocationDescriptionChanged(
    String description,
  ) = _StartLocationDescriptionChanged;

  // Nullable values represent cleared inputs for the optional itinerary stop.
  const factory CreateTourEvent.locationLatitudeChanged(double? value) =
      _LocationLatitudeChanged;
  const factory CreateTourEvent.locationLongitudeChanged(double? value) =
      _LocationLongitudeChanged;
  const factory CreateTourEvent.locationDescriptionChanged(String value) =
      _LocationDescriptionChanged;
  const factory CreateTourEvent.locationDayChanged(int? value) =
      _LocationDayChanged;

  const factory CreateTourEvent.maxGroupSizeChanged(int? value) =
      _MaxGroupSizeChanged;
  const factory CreateTourEvent.imagesChanged(List<String> images) =
      _ImagesChanged;

  const factory CreateTourEvent.submitTour() = _SubmitTour;
}
