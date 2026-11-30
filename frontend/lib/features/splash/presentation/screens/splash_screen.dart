import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/routing/route_manager.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

// Show the launch artwork, then enter the overview after the demo delay.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SplashBloc>()..add(SplashEvent.checkAuthStatus()),

      // Start the splash event as soon as the route creates its bloc.
      child: BlocListener<SplashBloc, SplashState>(
        listenWhen: (previous, current) =>
            previous.isLoading != current.isLoading,
        listener: (context, state) {
          if (state.isAuthenticated) {
            // Remove splash from the stack so Back cannot return to it.
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteManager.overview,
              (route) => false,
            );
          } else if (!state.isAuthenticated) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteManager.overview,
              (route) => false,
            );
          }
        },
        child: Scaffold(
          body: Container(
            width: double.infinity - 200,
            height: double.infinity - 200,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/splash.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
