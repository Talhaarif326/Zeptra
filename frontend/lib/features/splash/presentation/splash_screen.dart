import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/route_manger.dart';
import 'package:frontend/features/splash/presentation/bloc/splash_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SplashBloc()..add(const SplashEvent.checkAuthStatus()),

      child: BlocListener<SplashBloc, SplashState>(
        listenWhen: (previous, current) {
          return current.isLoading;
        },
        listener: (context, state) {
          if (state.isLoading) {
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
