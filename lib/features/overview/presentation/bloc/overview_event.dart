part of 'overview_bloc.dart';

// Carry the selected bottom-navigation item from the view to its bloc.
@freezed
sealed class OverviewEvent with _$OverviewEvent {
  const factory OverviewEvent.onBottomNavigationBarTap(int selectedIndex) =
      _OnBottomNavigationBarTap;
}
