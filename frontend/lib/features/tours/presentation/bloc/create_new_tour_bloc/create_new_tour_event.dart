part of 'create_new_tour_bloc.dart';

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
  const factory CreateNewTourEvent.durationChanged(int duration) =
      _DurationChanged;
  const factory CreateNewTourEvent.maxGroupSizeChanged(int maxGroupSize) =
      _MaxGroupSizeChanged;
  const factory CreateNewTourEvent.locationChanged(
    TourLocationEntity location,
  ) = _LocationChanged;

  const factory CreateNewTourEvent.onAddTour() = _OnAddTour;
}
