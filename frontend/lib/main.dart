import 'package:flutter/material.dart';
import 'package:frontend/core/route_manger.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zeptra',
      initialRoute: RouteManger.splash,
      onGenerateRoute: RouteGenerator.onGenerate,
    );
  }
}
