import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/presentation/forgot_password/bloc/forgot_password_bloc.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ForgotPasswordBloc(authRepository: getIt<AuthRepository>()),
      child: BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
        listenWhen: (previous, current) => previous.message != current.message,
        listener: (context, state) {
          if (state.status.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message ?? 'Password reset link sent.'),
              ),
            );
            Navigator.of(context).pushReplacementNamed(
              RouteManager.resetPassword,
              arguments: state.email,
            );
          } else if (state.status.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message ?? 'Failed to send password reset link.',
                ),
              ),
            );
          }
        },
        child: BlocBuilder<ForgotPasswordBloc, ForgotPasswordState>(
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(),
              body: SafeArea(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.primaryLight, AppColors.background],
                      stops: [0, 0.28],
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppPadding.padding24,
                      vertical: AppPadding.padding32,
                    ),
                    child: Form(
                      key: _formKey,
                      child: TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 480),
                        tween: Tween(begin: 0.0, end: 1.0),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) => Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 16 * (1 - value)),
                            child: child,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text('ZEPTRA', style: AppTheme.brandLabel),
                            const SizedBox(height: AppSize.sizeDouble32),
                            Text(
                              'Forgot password?',
                              style: Theme.of(context).textTheme.headlineLarge,
                            ),
                            const SizedBox(height: AppSize.sizeDouble10),
                            const Text(
                              'Enter the email address linked to your account to reset your password.',
                            ),
                            const SizedBox(height: AppSize.sizeDouble32),
                            TextFormField(
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.email],
                              autocorrect: false,
                              decoration: const InputDecoration(
                                labelText: 'Email address',
                                hintText: 'you@example.com',
                                prefixIcon: Icon(Icons.mail_outline_rounded),
                              ),
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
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
                                context.read<ForgotPasswordBloc>().add(
                                  ForgotPasswordEvent.onEmailChanged(
                                    email: value,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: AppSize.sizeDouble28),
                            FilledButton(
                              onPressed: () {
                                if (!_formKey.currentState!.validate()) return;

                                context.read<ForgotPasswordBloc>().add(
                                  ForgotPasswordEvent.onSubmitEmails(),
                                );
                                FocusScope.of(context).unfocus();
                              },
                              child: const Text('Continue'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
