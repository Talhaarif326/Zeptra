import 'package:flutter/material.dart';
import 'package:frontend/features/auth/presentation/forgot_password/screens/forgot_password_screen.dart';
import 'package:frontend/features/auth/presentation/reset_password/reset_password_screen.dart';
import 'package:frontend/features/tours/presentation/screens/my_bookings_screen.dart';
import 'package:frontend/features/tours/presentation/screens/home_screen.dart';
import 'package:frontend/features/auth/presentation/login/login_screen.dart';
import 'package:frontend/features/overview/presentation/screens/overview_screen.dart';
import 'package:frontend/features/auth/presentation/signup/signup_screen.dart';
import 'package:frontend/features/splash/presentation/screens/splash_screen.dart';

// Keep named route strings in one place so callers and the route generator agree.
class RouteManager {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String home = '/home';
  static const String overview = '/overview';
  static const String newTour = '/new-tour';
  // Reserved route name; tour cards currently push their detail page directly.
  static const String tourDetails = '/tour-details';
  // Named route for the current user’s bookings.
  static const String myBookings = '/booking';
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
      case RouteManager.forgotPassword:
        return MaterialPageRoute(
          builder: (context) => const ForgotPasswordScreen(),
        );
      case RouteManager.resetPassword:
        final email = route.arguments;
        if (email is! String || email.isEmpty) {
          return MaterialPageRoute(
            builder: (context) => const ForgotPasswordScreen(),
          );
        }
        return MaterialPageRoute(
          builder: (context) => ResetPasswordScreen(email: email),
        );
      case RouteManager.overview:
        return MaterialPageRoute(builder: (context) => const OverviewScreen());
      case RouteManager.myBookings:
        return MaterialPageRoute(
          builder: (context) => const MyBookingsScreen(),
        );
      // Return null for names this generator does not handle.
      default:
        return null;
    }
  }
}
