import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/features/profile/domain/repository/profile_repository.dart';
import 'package:frontend/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

class UpdateProfileScreen extends StatelessWidget {
  const UpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = getIt<SplashBloc>().state;
    final theme = Theme.of(context);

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
            appBar: AppBar(title: const Text('Update profile')),
            body: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppPadding.padding20),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(AppSize.sizeDouble20),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: AppSize.sizeDouble24,
                          backgroundColor: AppColors.primary,
                          child: Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: AppSize.sizeDouble12),
                        Expanded(
                          child: Text(
                            'Keep your account details up to date',
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSize.sizeDouble24),
                  TextFormField(
                    initialValue: user.username,
                    decoration: const InputDecoration(labelText: 'Name'),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: (value) {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.onUsernameChanged(username: value),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: user.useremail,
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    textInputAction: TextInputAction.done,
                    onChanged: (value) {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.onUseremailChanged(useremail: value),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () {
                      context.read<ProfileBloc>().add(
                        const ProfileEvent.onUpdateProfile(),
                      );
                    },
                    child: const Text('Update profile'),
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
