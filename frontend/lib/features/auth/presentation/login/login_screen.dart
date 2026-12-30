import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

// Connect the login form to the shared bloc and react to submission results.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    // Reuse the locator-owned bloc without closing it when this route is removed.
    return BlocProvider(
      create: (context) => LoginBloc(authRepository: getIt<AuthRepository>()),
      // Handle navigation and feedback separately from rebuilding form widgets.
      child: BlocListener<LoginBloc, LoginState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == ApiStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.successMessage!,
                  selectionColor: AppColors.success,
                ),
              ),
            );
            // Remove previous routes after successful demo sign-in.
            // This comparison reads authentication state; it does not update the bloc.
            getIt<SplashBloc>().state.isAuthenticated == true;
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(RouteManager.overview, (route) => false);
          } else if (state.status == ApiStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage!,
                  selectionColor: AppColors.failure,
                ),
              ),
            );
          }
        },
        child: LoginView(),
      ),
    );
  }
}

// Collect credentials and validate their format before dispatching submission.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primaryLight, AppColors.background],
              stops: [0, 0.34],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.padding24,
              vertical: AppPadding.padding32,
            ),
            child: Form(
              key: formKey,
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 500),
                tween: Tween(begin: 0.0, end: 1.0),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                const Text('ZEPTRA', style: AppTheme.brandLabel),
                const SizedBox(height: AppSize.sizeDouble32),
                Text('Welcome back', style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSize.sizeDouble10),
                const Text('Sign in to your account to get started.'),
                const SizedBox(height: AppSize.sizeDouble32),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  autocorrect: false,
                  decoration: const InputDecoration(
                    labelText: 'Email address',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (email.isEmpty) {
                      return 'Enter your email address.';
                    }
                    if (!RegExp(
                      r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                    ).hasMatch(email)) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    context.read<LoginBloc>().add(
                      LoginEvent.onEmailChanged(email: value),
                    );
                  },
                ),

                const SizedBox(height: AppSize.sizeDouble20),
                BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    return TextFormField(
                      obscureText: !state.isPasswordVisible,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          tooltip: !state.isPasswordVisible
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () => context.read<LoginBloc>().add(
                            LoginEvent.onPasswordToggle(),
                          ),
                          icon: Icon(
                            state.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? 'Enter your password.'
                          : null,
                      onChanged: (value) {
                        context.read<LoginBloc>().add(
                          LoginEvent.onPasswordChanged(password: value),
                        );
                      },
                    );
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      RouteManager.forgotPassword,
                    ),
                    child: const Text('Forgot password?'),
                  ),
                ),
                const SizedBox(height: AppSize.sizeDouble28),
                BlocBuilder<LoginBloc, LoginState>(
                  builder: (context, state) {
                    return FilledButton(
                      onPressed: () {
                        // Field validators must pass before the bloc checks the demo credentials.
                        if (formKey.currentState!.validate()) {
                          context.read<LoginBloc>().add(
                            LoginEvent.onLoginPressed(),
                          );
                        }
                      },
                      child: const Text('Sign in'),
                    );
                  },
                ),
                const SizedBox(height: AppSize.sizeDouble24),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, RouteManager.register),
                  child: const Text(
                    'New to Zeptra? Create an account',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
