import 'package:flutter/material.dart';
import 'package:frontend/features/home/presentation/home_screen.dart';
import 'package:frontend/features/login/presentation/login_screen.dart';
import 'package:frontend/features/overview/presentation/overview_screen.dart';
import 'package:frontend/features/signup/presentation/singup_screen.dart';
import 'package:frontend/features/splash/presentation/splash_screen.dart';

class RouteManager {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String overview = '/overview';
  static const String tourDetails = '/tour-details';
}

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
      default:
        return null;
    }
  }
}
