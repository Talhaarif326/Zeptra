import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:frontend/core/api_status/api_status.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/network/api_result.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;
  ProfileBloc({required this.profileRepository})
    : super(
        ProfileState(
          username: getIt<SplashBloc>().state.username,
          useremail: getIt<SplashBloc>().state.useremail,
        ),
      ) {
    on<ProfileEvent>((event, emit) async {
      await event.map(
        onUsernameChanged: (event) {
          emit(state.copyWith(username: event.username));
        },
        onUseremailChanged: (event) {
          emit(state.copyWith(useremail: event.useremail));
        },
        onUpdateProfile: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));

          final response = await profileRepository.updateProfile(
            name: state.username,
            email: state.useremail,
          );

          response.when(
            success: (result) {
              final updateUsername = result.name;
              final updatedEmail = result.email;
              emit(
                state.copyWith(
                  status: ApiStatus.success,
                  username: updateUsername,
                  useremail: updatedEmail,
                  message: result.message,
                ),
              );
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
        onCurrentPasswordChanged: (event) {
          emit(state.copyWith(currentPassword: event.currentPassword));
        },
        onNewPasswordChanged: (event) {
          emit(state.copyWith(newPassword: event.newPassword));
        },
        onConfirmPasswordChanged: (event) {
          emit(state.copyWith(confirmPassword: event.confirmPassword));
        },
        onUpdatePassword: (event) async {
          emit(state.copyWith(status: ApiStatus.loading));

          final resposne = await profileRepository.updatePassword(
            currentPassword: state.currentPassword,
            password: state.newPassword,
            confirmPassword: state.confirmPassword,
          );

          resposne.when(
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
                  errorMessage: error.message,
                ),
              );
            },
          );
        },
      );
    });
  }
}
