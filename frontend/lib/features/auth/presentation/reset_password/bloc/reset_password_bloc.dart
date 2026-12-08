import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/apistatus/api_status.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/domain/usercases/auth_request_model.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';
part 'reset_password_bloc.freezed.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final AuthRepository authRepository;
  ResetPasswordBloc({required this.authRepository})
    : super(const ResetPasswordState()) {
    on<ResetPasswordEvent>((event, emit) async {
      await event.map(
        onPasswordChanged: (event) {
          emit(state.copyWith(password: event.password));
        },
        onConfirmPasswordChanged: (event) {
          emit(state.copyWith(confirmPassword: event.confirmPassword));
        },
        onOtpChanged: (event) {
          emit(state.copyWith(otp: event.otp));
        },
        onSubmit: (event) async {
          emit(state.copyWith(status: ApiStatus.loading, message: null));
          final params = ResetPasswordParams(
            token: state.otp.toString(),
            password: state.password,
            confirmPassword: state.confirmPassword,
          );
          final response = await authRepository.resetPassword(
            state.otp.toString(),
            params,
          );

          response.when(
            success: (result) {
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  message: result.message,
                ),
              );
            },
            failure: (error) {
              emit(
                state.copyWith(
                  status: ApiStatus.failure,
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
