import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:frontend/core/di/service_locator.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/core/routing/route_manager.dart';

// Initialize Flutter and register dependencies before building the widget tree.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  // Apply the publishable key before any screen initializes Stripe UI.
  Stripe.publishableKey = dotenv.get('STRIPE_PUBLISHABLE_KEY');
  await Stripe.instance.applySettings();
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
