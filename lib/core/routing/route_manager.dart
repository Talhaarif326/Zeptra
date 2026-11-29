import 'package:flutter/material.dart';
import 'package:frontend/features/tours/presentation/screens/home_screen.dart';
import 'package:frontend/features/auth/presentation/login/login_screen.dart';
import 'package:frontend/features/overview/presentation/screens/overview_screen.dart';
import 'package:frontend/features/auth/presentation/signup/signup_screen.dart';
import 'package:frontend/features/splash/presentation/screens/splash_screen.dart';
import 'package:frontend/features/tours/presentation/screens/create_new_tour_widget.dart';

// Keep named route strings in one place so callers and the route generator agree.
class RouteManager {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String overview = '/overview';
  static const String newTour = '/new-tour';
  // Reserved route name; tour cards currently push their detail page directly.
  static const String tourDetails = '/tour-details';
}

// Build the page associated with each supported named route.
class RouteGenerator {
  static Route<dynamic>? onGenerate(RouteSettings route) {
    switch (route.name) {
      case RouteManager.splash:
        return MaterialPageRoute(builder: (context) => const SplashScreen());
      case RouteManager.login:
        return MaterialPageRoute(builder: (context) => const LoginScreen());
      case RouteManager.home:
        return MaterialPageRoute(builder: (context) => const HomeScreen());
      case RouteManager.register:
        return MaterialPageRoute(builder: (context) => const SignupScreen());
      case RouteManager.overview:
        return MaterialPageRoute(builder: (context) => const OverviewScreen());
      case RouteManager.newTour:
        return MaterialPageRoute(
          builder: (context) => const CreateNewTourWidget(),
        );
      // Return null for names this generator does not handle.
      default:
        return null;
    }
  }
}
