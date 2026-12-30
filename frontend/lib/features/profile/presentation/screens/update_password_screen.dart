import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';
import 'package:frontend/features/profile/presentation/bloc/profile_bloc.dart';

class UpdatePasswordScreen extends StatelessWidget {
  const UpdatePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scope the password fields and submission result to this screen.
    return BlocProvider(
      create: (context) =>
          ProfileBloc(profileRepository: getIt<ProfileRepository>()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == ApiStatus.success) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (state.status == ApiStatus.failure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text('Update password')),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppPadding.padding20),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(
                        AppSize.sizeDouble20,
                      ),
                    ),
                    child: const Row(
                      children: [
                        CircleAvatar(
                          radius: AppSize.sizeDouble24,
                          backgroundColor: AppColors.primary,
                          child: Icon(
                            Icons.lock_outline_rounded,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Text(
                            'Use at least 8 characters for a strong password',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble24),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Current password',
                    ),
                    textInputAction: TextInputAction.next,
                    onChanged: (value) {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.onCurrentPasswordChanged(
                          currentPassword: value,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'New password',
                    ),
                    textInputAction: TextInputAction.next,
                    autovalidateMode: AutovalidateMode.onUserInteraction,

                    validator: (value) {
                      final password = value?.trim() ?? '';
                      if (password.isEmpty) {
                        return 'Password is required';
                      }
                      if (password.length < 8) {
                        return 'Password must be at least 8 characters long';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.onNewPasswordChanged(newPassword: value),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirm new password',
                    ),
                    textInputAction: TextInputAction.done,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      final confirmPassword = value?.trim() ?? '';
                      final newPassword = state.newPassword;
                      if (confirmPassword.isEmpty) {
                        return 'Please confirm your new password';
                      }
                      if (confirmPassword != newPassword) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.onConfirmPasswordChanged(
                          confirmPassword: value,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () {
                      context.read<ProfileBloc>().add(
                        const ProfileEvent.onUpdatePassword(),
                      );
                    },
                    child: const Text('Update password'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
