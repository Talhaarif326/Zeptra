import 'package:flutter/material.dart';
import 'package:frontend/features/login/presentation/login_screen.dart';
import 'package:frontend/features/signup/presentation/singup_screen.dart';
import 'package:frontend/features/splash/presentation/splash_screen.dart';

class RouteManger {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
}

class RouteGenerator {
  static Route<dynamic>? onGenerate(RouteSettings route) {
    switch (route.name) {
      case RouteManger.splash:
        return MaterialPageRoute(builder: (context) => const SplashScreen());
      case RouteManger.login:
        return MaterialPageRoute(builder: (context) => const LoginScreen());
      case RouteManger.register:
        return MaterialPageRoute(builder: (context) => const SignupScreen());
      default:
        return null;
    }
  }
}
