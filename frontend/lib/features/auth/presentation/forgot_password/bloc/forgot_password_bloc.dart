import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/api_status/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';
part 'forgot_password_bloc.freezed.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final AuthRepository authRepository;
  ForgotPasswordBloc({required this.authRepository})
    : super(const ForgotPasswordState()) {
    on<ForgotPasswordEvent>((event, emit) async {
      await event.map(
        onEmailChanged: (event) {
          emit(state.copyWith(email: event.email, message: null));
        },
        onSubmitEmails: (event) async {
          emit(state.copyWith(status: ApiStatus.loading, message: null));
          final response = await authRepository.forgotPassword(state.email!);

          response.when(
            success: (message) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  email: state.email,
                  message: message,
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
                  email: null,
                  message: error.message,
                ),
              );
            },
          );
        },
      );
    });
  }
}
