import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

// Route from the locally stored token; its presence does not verify server-side validity.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final TokenStorageService tokenStorageService;
  SplashBloc({required this.tokenStorageService}) : super(SplashState()) {
    on<_CheckAuthStatus>((event, emit) async {
      await event.map(
        checkAuthStatus: (event) async {
          emit(state.copyWith(isLoading: true));
          await Future.delayed(const Duration(seconds: 2));
          final response = await tokenStorageService.getAccessToken();

          response.when(
            success: (token) {
              if (token != null && token.isNotEmpty) {
                emit(state.copyWith(isLoading: false, isAuthenticated: true));
              } else {
                emit(state.copyWith(isLoading: false, isAuthenticated: false));
              }
            },
            failure: (error) {
              emit(state.copyWith(isLoading: false, isAuthenticated: false));
            },
          );
        },
        isAuthenticated: (event) {
          emit(state.copyWith(isAuthenticated: true));
        },
      );
    });
  }
}
