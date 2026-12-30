import 'package:flutter/services.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/auth/domain/repository/auth_repository.dart';
import 'package:frontend/features/auth/presentation/reset_password/bloc/reset_password_bloc.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.email});

  final String email;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  bool _showPassword = false;
  bool _showConfirmation = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ResetPasswordBloc(authRepository: getIt<AuthRepository>()),
      child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status.isSuccess && state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(RouteManager.home, (_) => false);
          } else if (state.status.isFailure && state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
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
                      duration: const Duration(milliseconds: 500),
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
                        'Reset password',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: AppSize.sizeDouble10),
                      Text(
                        'Enter the verification code for ${widget.email} and choose a new password.',
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Change email'),
                        ),
                      ),
                      const SizedBox(height: AppSize.sizeDouble20),
                      TextFormField(
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        maxLength: 6,
                        decoration: const InputDecoration(
                          labelText: 'Verification code (OTP)',
                          hintText: 'Enter 6-digit code',
                          prefixIcon: Icon(Icons.pin_outlined),
                          counterText: '',
                        ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) =>
                            RegExp(r'^\d{6}$').hasMatch(value ?? '')
                            ? null
                            : 'Enter the 6-digit verification code.',
                        onChanged: (value) {
                          final otp = int.parse(value);
                          context.read<ResetPasswordBloc>().add(
                            ResetPasswordEvent.onOtpChanged(otp),
                          );
                        },
                      ),
                      const SizedBox(height: AppSize.sizeDouble20),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: !_showPassword,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.newPassword],
                        decoration: InputDecoration(
                          labelText: 'New password',
                          helperText: 'Use at least 8 characters.',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            tooltip: _showPassword
                                ? 'Hide password'
                                : 'Show password',
                            onPressed: () =>
                                setState(() => _showPassword = !_showPassword),
                            icon: Icon(
                              _showPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter a new password.';
                          }
                          if (value.length < 8) {
                            return 'Use at least 8 characters.';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          context.read<ResetPasswordBloc>().add(
                            ResetPasswordEvent.onPasswordChanged(value),
                          );
                        },
                      ),
                      const SizedBox(height: AppSize.sizeDouble20),
                      TextFormField(
                        obscureText: !_showConfirmation,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.newPassword],
                        decoration: InputDecoration(
                          labelText: 'Confirm new password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            tooltip: _showConfirmation
                                ? 'Hide password'
                                : 'Show password',
                            onPressed: () => setState(
                              () => _showConfirmation = !_showConfirmation,
                            ),
                            icon: Icon(
                              _showConfirmation
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Confirm your new password.';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match.';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          context.read<ResetPasswordBloc>().add(
                            ResetPasswordEvent.onConfirmPasswordChanged(value),
                          );
                        },
                      ),
                      const SizedBox(height: AppSize.sizeDouble28),
                      FilledButton(
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) return;

                          FocusScope.of(context).unfocus();

                          context.read<ResetPasswordBloc>().add(
                            ResetPasswordEvent.onSubmit(),
                          );
                        },
                        child: const Text('Reset password'),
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
    );
  }
}
