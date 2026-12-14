import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/core/storage/token_storage_service.dart';
import 'package:frontend/features/splash/domain/repository/get_me_repository.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

// Route from the locally stored token; its presence does not verify server-side validity.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final TokenStorageService tokenStorageService;
  final GetMeRepository getMeRepository;
  SplashBloc({required this.tokenStorageService, required this.getMeRepository})
    : super(SplashState()) {
    on<SplashEvent>((event, emit) async {
      await event.map(
        checkAuthStatus: (event) async {
          emit(state.copyWith(isLoading: true));
          await Future.delayed(const Duration(seconds: 2));
          final response = await tokenStorageService.getAccessToken();

          final token = response.when(
            success: (token) => token,
            failure: (error) {
              return null;
            },
          );

          if (token == null || token.isEmpty) {
            emit(state.copyWith(isLoading: false, isAuthenticated: false));
            return;
          }

          final getMeResponse = await getMeRepository.getMe();

          getMeResponse.when(
            success: (result) {
              emit(
                state.copyWith(
                  isLoading: false,
                  isAuthenticated: true,
                  username: result.name,
                  useremail: result.email,
                ),
              );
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
