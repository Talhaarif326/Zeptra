import 'package:flutter/material.dart';
import 'package:frontend/core/app_theme.dart';
import 'package:frontend/core/route_manger.dart';
import 'package:frontend/features/login/presentation/bloc/login_bloc.dart';
import 'package:get_it/get_it.dart';

// Share dependencies between screens through one application-wide locator.
final getIt = GetIt.instance;

// Create LoginBloc on first use and reuse its demo sign-in state across routes.
void setUpLocator() {
  getIt.registerLazySingleton(() => LoginBloc());
}

// Initialize Flutter and register dependencies before building the widget tree.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpLocator();
  runApp(const MyApp());
}

// Apply the shared theme and start navigation at the splash route.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zeptra',
      theme: AppTheme.light,
      initialRoute: RouteManager.splash,
      onGenerateRoute: RouteGenerator.onGenerate,
    );
  }
}
