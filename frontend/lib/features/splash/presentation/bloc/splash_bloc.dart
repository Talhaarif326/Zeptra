import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

// Delay the initial navigation for the demo splash; no session is checked yet.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState()) {
    on<_CheckAuthStatus>((event, emit) async {
      await Future<void>.delayed(const Duration(seconds: 2));
      // Avoid emitting after the handler has been cancelled or the bloc closed.
      if (!emit.isDone) {
        emit(state.copyWith(isLoading: true));
      }
    });
  }
}
