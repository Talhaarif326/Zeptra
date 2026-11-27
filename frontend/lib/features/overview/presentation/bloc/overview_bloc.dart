import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'overview_event.dart';
part 'overview_state.dart';
part 'overview_bloc.freezed.dart';

// Store the active bottom-navigation tab independently of authentication state.
class OverviewBloc extends Bloc<OverviewEvent, OverviewState> {
  OverviewBloc() : super(const OverviewState()) {
    on<_OnBottomNavigationBarTap>((event, emit) async {
      await event.map(
        onBottomNavigationBarTap: (event) {
          // The overview screen rebuilds its body from this selected index.
          emit(state.copyWith(selectedIndex: event.selectedIndex));
        },
      );
    });
  }
}
