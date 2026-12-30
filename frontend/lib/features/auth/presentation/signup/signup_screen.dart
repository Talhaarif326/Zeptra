import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/presentation/signup/bloc/signup_bloc.dart';

// Own the registration bloc and display feedback from demo submissions.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    // Create a fresh form state for this route; the provider closes its bloc on disposal.
    return BlocProvider(
      create: (context) =>
          SignupBloc(signupRepository: getIt<AuthRepository>()),
      child: BlocListener<SignupBloc, SignupState>(
        // Ignore the state emitted solely to clear a previous feedback message.
        listenWhen: (previous, current) => previous.status != current.status,

        listener: (context, state) {
          if (state.status.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.successMessage ?? 'Registration successful!',
                ),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(RouteManager.overview, (route) => false);
          } else if (state.status.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage ?? 'Registration failed!'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: const SignupView(),
      ),
    );
  }
}

// Validate registration fields in the UI and forward changes to SignupBloc.
class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final theme = Theme.of(context);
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
                duration: const Duration(milliseconds: 520),
                tween: Tween(begin: 0.0, end: 1.0),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 18 * (1 - value)),
                    child: child,
                  ),
                ),
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('ZEPTRA', style: AppTheme.brandLabel),
                const SizedBox(height: AppSize.sizeDouble32),
                Text(
                  'Create your account',
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSize.sizeDouble10),
                const Text('Join Zeptra and get started today.'),
                const SizedBox(height: AppSize.sizeDouble32),
                TextFormField(
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    hintText: 'Your full name',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  onChanged: (value) {
                    context.read<SignupBloc>().add(
                      SignupEvent.onNameChange(value),
                    );
                  },
                ),
                const SizedBox(height: AppSize.sizeDouble20),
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
                      return 'Email is required';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
                      return 'Please enter a valid email address';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    context.read<SignupBloc>().add(
                      SignupEvent.onEmailChange(value),
                    );
                  },
                ),
                const SizedBox(height: AppSize.sizeDouble20),
                BlocBuilder<SignupBloc, SignupState>(
                  builder: (context, state) {
                    return TextFormField(
                      obscureText: !state.isPasswordVisible,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          tooltip: !state.isPasswordVisible
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () {
                            context.read<SignupBloc>().add(
                              SignupEvent.onPasswordToggle(),
                            );
                          },
                          icon: Icon(
                            state.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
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
                        context.read<SignupBloc>().add(
                          SignupEvent.onPasswordChanged(value),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSize.sizeDouble20),
                BlocBuilder<SignupBloc, SignupState>(
                  builder: (context, state) {
                    return TextFormField(
                      obscureText: !state.isPasswordVisible,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          tooltip: state.isPasswordVisible
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () {
                            context.read<SignupBloc>().add(
                              SignupEvent.onPasswordToggle(),
                            );
                          },
                          icon: Icon(
                            state.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        // Compare confirmation with the password currently held by the bloc.
                        final confirmPassword = value?.trim() ?? '';
                        if (confirmPassword.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (confirmPassword != state.password) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        context.read<SignupBloc>().add(
                          SignupEvent.onConfirmPasswordChanged(value),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: AppSize.sizeDouble28),
                FilledButton(
                  onPressed: () {
                    // Only submit after the email and both password validators pass.
                    if (formKey.currentState!.validate()) {
                      context.read<SignupBloc>().add(
                        const SignupEvent.onSignupPressed(),
                      );
                    }
                  },
                  child: const Text('Create account'),
                ),
                const SizedBox(height: AppSize.sizeDouble24),
                TextButton(
                  // Return to the prior route when possible; otherwise replace signup with login.
                  onPressed: () => Navigator.canPop(context)
                      ? Navigator.pop(context)
                      : Navigator.pushReplacementNamed(
                          context,
                          RouteManager.login,
                        ),
                  child: const Text(
                    'Already have an account? Sign in',
                    textAlign: TextAlign.center,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, RouteManager.forgotPassword),
                  child: const Text('Forgot password?'),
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
