import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/apistatus/api_status.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

// Event and state definitions share this library; Freezed generates their helpers.
part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

// Submit current credentials through the repository and update shared session state on success.
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository authRepository;
  LoginBloc({required this.authRepository}) : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      // Route each event to its handler and emit updated immutable state.
      await event.map(
        onPasswordChanged: (event) {
          emit(
            state.copyWith(
              password: event.password,
              errorMessage: null,
              status: ApiStatus.initial,
            ),
          );
        },
        onEmailChanged: (event) {
          emit(
            state.copyWith(
              email: event.email,
              errorMessage: null,
              status: ApiStatus.initial,
            ),
          );
        },

        onLoginPressed: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));
          final result = await authRepository.login(
            LoginParams(email: state.email, password: state.password),
          );
          result.when(
            success: (result) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  errorMessage: result.message,
                ),
              );
              getIt<SplashBloc>().add(const SplashEvent.isAuthenticated());
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  errorMessage: error.message,
                ),
              );
            },
          );
        },
        onPasswordToggle: (event) {
          emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
        },
      );
    });
  }
}
