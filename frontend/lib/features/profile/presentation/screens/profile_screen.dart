import 'package:flutter/material.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/storage/token_storage_sevice.dart';
import 'package:frontend/core/theme/app_colors.dart';
import 'package:frontend/core/theme/appsize.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/auth/presentation/login/login_screen.dart';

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
            ? const ProfileScreenForLoggedIn()
            : ProfileScreenForNotLoggedIn(theme: theme),
      ),
    );
  }
}

// Guest profile offers navigation to sign-in and registration.
class ProfileScreenForNotLoggedIn extends StatelessWidget {
  const ProfileScreenForNotLoggedIn({super.key, required this.theme});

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

// Static account preview; name and email are sample values until backend integration.
class ProfileScreenForLoggedIn extends StatelessWidget {
  const ProfileScreenForLoggedIn({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppPadding.padding20),
      children: [
        const Center(
          child: CircleAvatar(
            radius: AppSize.sizeDouble40,
            backgroundColor: AppColors.primaryLight,
            child: Icon(
              Icons.person_outline_rounded,
              size: AppSize.sizeDouble40,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble16),
        Text(
          'Demo User',
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSize.sizeDouble4),
        const Text('user@example.com', textAlign: TextAlign.center),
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
                // Placeholder action: keep the callback empty until profile editing is connected.
                title: const Text('Change name'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {},
              ),
              const Divider(height: 1, indent: AppPadding.padding16),
              ListTile(
                leading: const Icon(
                  Icons.mail_outline_rounded,
                  color: AppColors.primary,
                ),
                // Placeholder action for the future email-change flow.
                title: const Text('Change email'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {},
              ),
              const Divider(height: 1, indent: AppPadding.padding16),
              ListTile(
                leading: const Icon(
                  Icons.lock_outline_rounded,
                  color: AppColors.primary,
                ),
                // Placeholder action for the future password-change flow.
                title: const Text('Change password'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSize.sizeDouble24),
        OutlinedButton.icon(
          onPressed: () async {
            final tokenStorage = getIt<TokenStorageService>();
            await tokenStorage.deleteAccessToken();

            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
              (route) => false,
            );
          },
          icon: const Icon(Icons.logout_rounded),
          label: const Text('Log out'),
        ),
      ],
    );
  }
}
