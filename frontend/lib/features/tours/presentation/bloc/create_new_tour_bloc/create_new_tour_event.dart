part of 'create_new_tour_bloc.dart';

// Field events update the shared form state; onAddTour submits its current values.
@freezed
sealed class CreateNewTourEvent with _$CreateNewTourEvent {
  const factory CreateNewTourEvent.tourNameChanged(String name) =
      _TourNameChanged;
  const factory CreateNewTourEvent.priceChanged(double price) = _PriceChanged;
  const factory CreateNewTourEvent.difficultyChanged(String difficulty) =
      _DifficultyChanged;
  const factory CreateNewTourEvent.summaryChanged(String summary) =
      _SummaryChanged;
  const factory CreateNewTourEvent.coverImageChanged(String coverImage) =
      _CoverImageChanged;
  const factory CreateNewTourEvent.latitude(double latitude) = _LatitudeChanged;
  const factory CreateNewTourEvent.longitude(double longitude) =
      _LongitudeChanged;
  const factory CreateNewTourEvent.startLocationDescriptionChanged(
    String description,
  ) = _StartLocationDescriptionChanged;

  // Nullable values represent cleared inputs for the optional itinerary stop.
  const factory CreateNewTourEvent.locationLatitudeChanged(double? value) =
      _LocationLatitudeChanged;
  const factory CreateNewTourEvent.locationLongitudeChanged(double? value) =
      _LocationLongitudeChanged;
  const factory CreateNewTourEvent.locationDescriptionChanged(String value) =
      _LocationDescriptionChanged;
  const factory CreateNewTourEvent.locationDayChanged(int? value) =
      _LocationDayChanged;

  const factory CreateNewTourEvent.maxGroupSizeChanged(int? value) =
      _MaxGroupSizeChanged;
  const factory CreateNewTourEvent.imagesChanged(List<String> images) =
      _ImagesChanged;

  const factory CreateNewTourEvent.onAddTour() = _OnAddTour;
}
