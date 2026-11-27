part of 'overview_bloc.dart';

// Tab index: 0 displays Home and 1 displays Profile; start on Home.
@freezed
sealed class OverviewState with _$OverviewState {
  const factory OverviewState({@Default(0) int selectedIndex}) = _OverviewState;
}
