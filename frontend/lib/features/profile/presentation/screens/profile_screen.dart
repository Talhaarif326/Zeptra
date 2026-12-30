import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/core/storage/token_storage_service.dart';
import 'package:frontend/features/auth/presentation/login/login_screen.dart';
import 'package:frontend/features/profile/presentation/screens/update_password_screen.dart';
import 'package:frontend/features/profile/presentation/screens/update_profile_screen.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

// Choose the guest or logged-in layout from the demo login status.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.isAuthenticated});

  final bool isAuthenticated;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('Profile')),
      body: SafeArea(
        child: isAuthenticated
            ? const AuthenticatedProfileView()
            : GuestProfileView(theme: theme),
      ),
    );
  }
}

// Guest profile offers navigation to sign-in and registration.
class GuestProfileView extends StatelessWidget {
  const GuestProfileView({super.key, required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppPadding.padding20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppPadding.padding20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: AppSize.sizeDouble40,
                  backgroundColor: AppColors.primaryLight,
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: AppSize.sizeDouble40,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppSize.sizeDouble16),
                Text(
                  'Welcome to Zeptra',
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSize.sizeDouble8),
                Text(
                  'Sign in to manage your account.',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSize.sizeDouble20),
                FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(RouteManager.login),
                  child: const Text('Sign in'),
                ),
                const SizedBox(height: AppSize.sizeDouble8),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(RouteManager.register),
                  child: const Text('Create an account'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// Account details reflect the shared authenticated user state.
class AuthenticatedProfileView extends StatelessWidget {
  const AuthenticatedProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppPadding.padding20),
      children: [
        const Center(
          child: CircleAvatar(
            radius: AppSize.sizeDouble40,
            backgroundColor: AppColors.primary,
            child: CircleAvatar(
              radius: AppSize.sizeDouble36,
              backgroundColor: AppColors.primaryLight,
              child: Icon(
                Icons.person_outline_rounded,
                size: AppSize.sizeDouble40,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        Text(
          getIt<SplashBloc>().state.username,
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSize.sizeDouble4),
        Text(getIt<SplashBloc>().state.useremail, textAlign: TextAlign.center),
        const SizedBox(height: AppSize.sizeDouble24),
        Text('Account details', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSize.sizeDouble12),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(
                  Icons.person_outline_rounded,
                  color: AppColors.primary,
                ),
                title: const Text('Update profile'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const UpdateProfileScreen(),
                  ),
                ),
              ),
              const Divider(height: 1, indent: AppPadding.padding16),
              ListTile(
                leading: const Icon(
                  Icons.lock_outline_rounded,
                  color: AppColors.primary,
                ),
                title: const Text('Change password'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const UpdatePasswordScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble24),
        OutlinedButton.icon(
          onPressed: () async {
            final tokenStorage = getIt<TokenStorageService>();
            await tokenStorage.deleteAccessToken();
            if (context.mounted) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            }
          },
          icon: const Icon(Icons.logout_rounded),
          label: const Text('Log out'),
        ),
      ],
    );
  }
}
